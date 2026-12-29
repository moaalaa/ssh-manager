package com.mix_code.ssh_manager

import android.Manifest
import android.app.Notification
import android.app.NotificationManager
import android.app.PendingIntent
import android.content.Context
import android.content.Intent
import android.content.pm.PackageManager
import android.os.Build
import android.view.WindowManager
import io.flutter.embedding.android.FlutterFragmentActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterFragmentActivity() {
    private var pendingPermissionResult: MethodChannel.Result? = null

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        SshSessionForegroundService.ensureChannels(this)

        MethodChannel(
            flutterEngine.dartExecutor.binaryMessenger,
            SCREEN_SECURITY_CHANNEL,
        ).setMethodCallHandler { call, result ->
            when (call.method) {
                "setSecureScreen" -> {
                    val enabled = call.arguments as? Boolean ?: false
                    runOnUiThread {
                        if (enabled) {
                            window.addFlags(WindowManager.LayoutParams.FLAG_SECURE)
                        } else {
                            window.clearFlags(WindowManager.LayoutParams.FLAG_SECURE)
                        }
                    }
                    result.success(null)
                }
                else -> result.notImplemented()
            }
        }

        MethodChannel(
            flutterEngine.dartExecutor.binaryMessenger,
            BACKGROUND_SESSIONS_CHANNEL,
        ).setMethodCallHandler { call, result ->
            when (call.method) {
                "startOrUpdateForegroundService" -> {
                    val title = call.argument<String>("title") ?: "Active SSH Sessions"
                    val body = call.argument<String>("body") ?: ""
                    val intent = Intent(this, SshSessionForegroundService::class.java).apply {
                        action = SshSessionForegroundService.ACTION_UPDATE
                        putExtra(SshSessionForegroundService.EXTRA_TITLE, title)
                        putExtra(SshSessionForegroundService.EXTRA_BODY, body)
                    }
                    try {
                        startForegroundService(intent)
                        result.success(true)
                    } catch (error: Exception) {
                        // Android 12+ may restrict starting FGS while backgrounded.
                        result.success(false)
                    }
                }
                "stopForegroundService" -> {
                    val intent = Intent(this, SshSessionForegroundService::class.java)
                    stopService(intent)
                    result.success(null)
                }
                "showCommandCompleteNotification" -> {
                    if (!hasPostNotificationPermission()) {
                        result.success(false)
                        return@setMethodCallHandler
                    }
                    val notificationId = call.argument<Int>("notificationId") ?: 5001
                    val title = call.argument<String>("title") ?: "Command finished"
                    val body = call.argument<String>("body") ?: ""
                    showCommandCompleteNotification(notificationId, title, body)
                    result.success(true)
                }
                "hasNotificationPermission" -> {
                    result.success(hasPostNotificationPermission())
                }
                "requestNotificationPermission" -> {
                    if (Build.VERSION.SDK_INT < Build.VERSION_CODES.TIRAMISU ||
                        hasPostNotificationPermission()
                    ) {
                        result.success(true)
                        return@setMethodCallHandler
                    }
                    if (pendingPermissionResult != null) {
                        result.success(false)
                        return@setMethodCallHandler
                    }
                    pendingPermissionResult = result
                    requestPermissions(
                        arrayOf(Manifest.permission.POST_NOTIFICATIONS),
                        REQUEST_POST_NOTIFICATIONS,
                    )
                }
                else -> result.notImplemented()
            }
        }
    }

    override fun onRequestPermissionsResult(
        requestCode: Int,
        permissions: Array<out String>,
        grantResults: IntArray,
    ) {
        if (requestCode == REQUEST_POST_NOTIFICATIONS) {
            val granted = grantResults.isNotEmpty() &&
                grantResults[0] == PackageManager.PERMISSION_GRANTED
            pendingPermissionResult?.success(granted)
            pendingPermissionResult = null
            return
        }
        super.onRequestPermissionsResult(requestCode, permissions, grantResults)
    }

    private fun hasPostNotificationPermission(): Boolean {
        return Build.VERSION.SDK_INT < Build.VERSION_CODES.TIRAMISU ||
            checkSelfPermission(Manifest.permission.POST_NOTIFICATIONS) ==
            PackageManager.PERMISSION_GRANTED
    }

    private fun showCommandCompleteNotification(
        notificationId: Int,
        title: String,
        body: String,
    ) {
        SshSessionForegroundService.ensureChannels(this)
        val launchIntent = Intent(this, MainActivity::class.java).apply {
            flags = Intent.FLAG_ACTIVITY_SINGLE_TOP or Intent.FLAG_ACTIVITY_CLEAR_TOP
        }
        val pendingIntent = PendingIntent.getActivity(
            this,
            notificationId,
            launchIntent,
            PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE,
        )
        val notification = Notification.Builder(
            this,
            SshSessionForegroundService.CHANNEL_COMMAND_COMPLETION,
        )
            .setSmallIcon(R.mipmap.ic_launcher)
            .setContentTitle(title)
            .setContentText(body)
            .setContentIntent(pendingIntent)
            .setAutoCancel(true)
            .build()

        val manager = getSystemService(Context.NOTIFICATION_SERVICE) as NotificationManager
        manager.notify(notificationId, notification)
    }

    companion object {
        private const val SCREEN_SECURITY_CHANNEL =
            "com.mix_code.ssh_manager/screen_security"
        private const val BACKGROUND_SESSIONS_CHANNEL =
            "com.mix_code.ssh_manager/background_sessions"
        private const val REQUEST_POST_NOTIFICATIONS = 9401
    }
}
