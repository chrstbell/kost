package com.example.kost_app

import android.content.Intent
import android.net.Uri
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterActivity() {
    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, "kost/link")
            .setMethodCallHandler { call, result ->
                if (call.method == "buka") {
                    val url = call.arguments as? String
                    if (url == null) {
                        result.error("gagal", "url kosong", null)
                    } else {
                        try {
                            startActivity(Intent(Intent.ACTION_VIEW, Uri.parse(url)))
                            result.success(null)
                        } catch (e: Exception) {
                            result.error("gagal", e.message, null)
                        }
                    }
                } else {
                    result.notImplemented()
                }
            }
    }
}
