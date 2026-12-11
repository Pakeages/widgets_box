import 'dart:io';

import 'package:flutter/widgets.dart';
import 'package:flutter_svg/flutter_svg.dart';

Widget fileImage(
  String path, {
  required bool svg,
  double? width,
  double? height,
  required BoxFit fit,
  required Widget error,
}) {
  final uri = Uri.tryParse(path);
  if (uri != null && uri.hasScheme && uri.scheme != 'file') return error;
  if (uri?.scheme == 'file' &&
      (uri!.hasQuery ||
          uri.hasFragment ||
          uri.userInfo.isNotEmpty ||
          (uri.host.isNotEmpty && uri.host != 'localhost'))) {
    return error;
  }
  final file = uri?.scheme == 'file' ? File.fromUri(uri!) : File(path);
  if (svg) {
    return SvgPicture.file(
      file,
      width: width,
      height: height,
      fit: fit,
      errorBuilder: (_, _, _) => error,
    );
  }
  return Image.file(
    file,
    width: width,
    height: height,
    fit: fit,
    errorBuilder: (_, _, _) => error,
  );
}
