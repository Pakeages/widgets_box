package com.example.example

import android.content.pm.ApplicationInfo
import android.view.View
import android.view.ViewGroup
import android.view.inputmethod.EditorInfo
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.android.FlutterView
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterActivity() {
    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        // Integration-only native keyboard recipient; never registered in release.
        if (applicationInfo.flags and ApplicationInfo.FLAG_DEBUGGABLE == 0) return
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, "widgets_box.qa/native_input")
            .setMethodCallHandler { call, result ->
                if (call.method != "insertText") {
                    result.notImplemented()
                    return@setMethodCallHandler
                }
                val text = call.arguments as? String
                val flutterView = findFlutterView(window.decorView)
                if (text == null || text.length > 100 || flutterView?.hasFocus() != true) {
                    result.success(false)
                    return@setMethodCallHandler
                }
                val connection = flutterView.onCreateInputConnection(EditorInfo())
                result.success(connection?.commitText(text, 1) == true)
            }
    }

    private fun findFlutterView(view: View): FlutterView? {
        if (view is FlutterView) return view
        if (view is ViewGroup) {
            for (index in 0 until view.childCount) {
                findFlutterView(view.getChildAt(index))?.let { return it }
            }
        }
        return null
    }
}
