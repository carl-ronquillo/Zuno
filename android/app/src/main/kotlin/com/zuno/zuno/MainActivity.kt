package com.zuno.zuno

import android.app.ActivityManager
import android.content.Context
import android.content.Intent
import android.os.Bundle
import androidx.core.view.WindowCompat
import androidx.core.view.WindowInsetsCompat
import androidx.core.view.WindowInsetsControllerCompat
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.embedding.engine.FlutterEngineCache
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterActivity() {
    companion object {
        private const val LAUNCHER_CHANNEL = "com.zuno.zuno/launcher"
        private const val OVERLAY_ENGINE_TAG = "myCachedEngine"
    }

    private var overlayChannelAttached = false

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        registerLauncherChannel(flutterEngine)
    }

    override fun onPostResume() {
        super.onPostResume()
        attachLauncherToOverlayEngine()
    }

    override fun onPause() {
        attachLauncherToOverlayEngine()
        super.onPause()
    }

    private fun attachLauncherToOverlayEngine() {
        val overlayEngine = FlutterEngineCache.getInstance().get(OVERLAY_ENGINE_TAG)
        if (overlayEngine != null && !overlayChannelAttached) {
            registerLauncherChannel(overlayEngine)
            overlayChannelAttached = true
        }
    }

    private fun registerLauncherChannel(engine: FlutterEngine) {
        MethodChannel(engine.dartExecutor.binaryMessenger, LAUNCHER_CHANNEL)
            .setMethodCallHandler { call, result ->
                if (call.method == "bringToForeground") {
                    result.success(bringZunoToFront())
                } else {
                    result.notImplemented()
                }
            }
    }

    private fun bringZunoToFront(): Boolean {
        return try {
            val am = applicationContext.getSystemService(Context.ACTIVITY_SERVICE) as? ActivityManager
            if (am != null && taskId != -1) {
                try {
                    am.moveTaskToFront(taskId, ActivityManager.MOVE_TASK_WITH_HOME)
                } catch (_: Exception) {
                }
            }
            val intent = packageManager.getLaunchIntentForPackage(packageName)?.apply {
                addFlags(
                    Intent.FLAG_ACTIVITY_NEW_TASK or
                        Intent.FLAG_ACTIVITY_REORDER_TO_FRONT or
                        Intent.FLAG_ACTIVITY_SINGLE_TOP
                )
            }
            if (intent != null) {
                applicationContext.startActivity(intent)
                true
            } else {
                false
            }
        } catch (_: Exception) {
            false
        }
    }

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        hideSystemNavigationBar()
    }

    override fun onWindowFocusChanged(hasFocus: Boolean) {
        super.onWindowFocusChanged(hasFocus)
        if (hasFocus) {
            hideSystemNavigationBar()
        }
    }

    private fun hideSystemNavigationBar() {
        val controller = WindowCompat.getInsetsController(window, window.decorView)
        controller.systemBarsBehavior =
            WindowInsetsControllerCompat.BEHAVIOR_SHOW_TRANSIENT_BARS_BY_SWIPE
        controller.hide(WindowInsetsCompat.Type.navigationBars())
    }
}
