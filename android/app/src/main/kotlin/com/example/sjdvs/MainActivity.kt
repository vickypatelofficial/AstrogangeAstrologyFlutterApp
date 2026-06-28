
package astrosane.com

import android.content.Intent
import android.os.Bundle
import android.util.Log
import io.flutter.embedding.android.FlutterFragmentActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterFragmentActivity() {

    private val CHANNEL = "astrosane.com/deep_link"
    private var deepLinkChannel: MethodChannel? = null

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)

        deepLinkChannel = MethodChannel(flutterEngine.dartExecutor.binaryMessenger, CHANNEL)

        deepLinkChannel?.setMethodCallHandler { call, result ->
            Log.d("DeepLink", "Flutter called: ${call.method}")
            result.success(null)
        }

        Log.d("DeepLink", "configureFlutterEngine called")

        // Move handleIntentDeepLink inside a post delay to ensure engine is ready
        intent?.let { safeIntent ->
            handleIntentDeepLink(safeIntent)
        }
    }

    override fun onNewIntent(intent: Intent) {
        super.onNewIntent(intent)
        setIntent(intent)
        Log.d("DeepLink", "onNewIntent: $intent")
        handleIntentDeepLink(intent)
    }

    private fun handleIntentDeepLink(intent: Intent?) {
        if (intent == null) return

        val data = intent.data
        Log.d("DeepLink", "handleIntentDeepLink data: $data")

        if (data != null) {
            val path = data.path?.removePrefix("/") ?: ""
            val params = mutableMapOf<String, String>()
            try {
                for (key in data.queryParameterNames) {
                    params[key] = data.getQueryParameter(key) ?: ""
                }
            } catch (e: Exception) {
                Log.e("DeepLink", "Error parsing query params", e)
            }

            Log.d("DeepLink", "Sending to Flutter: path=$path params=$params")

            deepLinkChannel?.invokeMethod(
                "navigateTo",
                mapOf("path" to path, "params" to params)
            )
        }
    }
}
