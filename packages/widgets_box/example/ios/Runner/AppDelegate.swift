import Flutter
import UIKit

@main
@objc class AppDelegate: FlutterAppDelegate, FlutterImplicitEngineDelegate {
  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }

  func didInitializeImplicitFlutterEngine(_ engineBridge: FlutterImplicitEngineBridge) {
    GeneratedPluginRegistrant.register(with: engineBridge.pluginRegistry)
    #if DEBUG
    // Exercise UIKit's real keyboard recipient, without TextInputClient mocks.
    let registrar = engineBridge.pluginRegistry.registrar(forPlugin: "NativeInputProbe")!
    FlutterMethodChannel(name: "widgets_box.qa/native_input", binaryMessenger: registrar.messenger())
      .setMethodCallHandler { [weak self] call, result in
        guard call.method == "insertText" else {
          result(FlutterMethodNotImplemented)
          return
        }
        guard let text = call.arguments as? String, text.count <= 100,
          let scene = UIApplication.shared.connectedScenes.first as? UIWindowScene,
          let window = scene.windows.first(where: { $0.isKeyWindow }),
          let input = self?.keyboardRecipient(in: window)
        else {
          result(false)
          return
        }
        input.insertText(text)
        result(true)
      }
    #endif
  }
  #if DEBUG
  private func keyboardRecipient(in view: UIView) -> (any UIKeyInput)? {
    if view.isFirstResponder,
      String(describing: type(of: view)).hasPrefix("Flutter"),
      String(describing: type(of: view)).hasSuffix("TextInputView"),
      let input = view as? any UIKeyInput {
      return input
    }
    for child in view.subviews {
      if let input = keyboardRecipient(in: child) { return input }
    }
    return nil
  }
  #endif
}
