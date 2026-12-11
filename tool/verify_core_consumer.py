#!/usr/bin/env python3
"""Resolve and compile an independent core consumer outside the workspace."""
import argparse
import json
from pathlib import Path
import shutil
import subprocess
import tempfile

parser = argparse.ArgumentParser()
parser.add_argument('--flutter', default='flutter')
parser.add_argument('--output', type=Path)
args = parser.parse_args()
root = Path(__file__).resolve().parent.parent
forbidden = {'shorebird_code_push', 'package_info_plus', 'cached_network_image',
             'country_code_picker', 'phone_numbers_parser', 'lottie', 'flutter_svg',
             'url_launcher', 'widgets_box_app_tools', 'widgets_box_shorebird', 'smart_localize'}
output = args.output or Path(tempfile.mkdtemp(prefix='widgets-box-core-consumer-'))
output.mkdir(parents=True, exist_ok=True)
shutil.copytree(root / 'integration_test/core_consumer', output, dirs_exist_ok=True)
(output / 'pubspec.yaml').write_text('''name: core_consumer
publish_to: none
environment:
  sdk: ^3.14.0
dependencies:
  flutter:
    sdk: flutter
  material_ui: ^1.13.0
  widgets_box:
    path: ''' + json.dumps(str(root / 'packages/widgets_box')) + '''
flutter:
  uses-material-design: true
''')

def run(*command, capture=False):
    return subprocess.run([args.flutter, *command], cwd=output, check=True,
                          text=True, stdout=subprocess.PIPE if capture else None)

run('pub', 'get')
deps = json.loads(run('pub', 'deps', '--json', capture=True).stdout)
leaked = forbidden.intersection(package['name'] for package in deps['packages'])
if leaked:
    raise SystemExit('Unexpected core dependencies: ' + ', '.join(sorted(leaked)))
print('Verified: no optional integrations in independent core dependency graph.', flush=True)
run('analyze', '--no-pub')
run('build', 'web', '--release', '--no-pub')
print(f'Core consumer compiled successfully: {output}', flush=True)
