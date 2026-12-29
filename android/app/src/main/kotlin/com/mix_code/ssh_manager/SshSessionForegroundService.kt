package com.mix_code.ssh_manager

import android.app.Notification
import android.app.NotificationChannel
import android.app.NotificationManager
import android.app.PendingIntent
import android.app.Service
import android.content.Context
import android.content.Intent
import android.content.pm.ServiceInfo
import android.os.Build
import android.os.IBinder

/**
 * Thin native Android Foreground Service (`specialUse`) that displays an
 * ongoing notification while user-initiated interactive SSH sessions remain
 * active (ADR-0012).
 *
 * Does NOT spawn a separate Dart isolate — Dart owns all SSH sockets inside
 * the main Flutter engine.
 */
class SshSessionForegroundService : Service() {
    override fun onBind(intent: Intent?): IBinder? = null

    override fun onCreate() {
        super.onCreate()
        ensureChannels(this)
    }

    override fun onStartCommand(intent: Intent?, flags: Int, startId: Int): Int {
        if (intent?.action == ACTION_STOP) {
            stopForeground(STOP_FOREGROUND_REMOVE)
            stopSelf()
            return START_NOT_STICKY
        }

        val title = intent?.getStringExtra(EXTRA_TITLE) ?: DEFAULT_TITLE
        val body = intent?.getStringExtra(EXTRA_BODY) ?: DEFAULT_BODY
        val notification = buildOngoingNotification(title, body)

        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.UPSIDE_DOWN_CAKE) {
            startForeground(
                FOREGROUND_NOTIFICATION_ID,
                notification,
                ServiceInfo.FOREGROUND_SERVICE_TYPE_SPECIAL_USE,
            )
        } else {
            startForeground(FOREGROUND_NOTIFICATION_ID, notification)
        }

        return START_NOT_STICKY
    }

    override fun onDestroy() {
        stopForeground(STOP_FOREGROUND_REMOVE)
        super.onDestroy()
    }

    private fun buildOngoingNotification(title: String, body: String): Notification {
        val launchIntent = Intent(this, MainActivity::class.java).apply {
            flags = Intent.FLAG_ACTIVITY_SINGLE_TOP or Intent.FLAG_ACTIVITY_CLEAR_TOP
        }
        val pendingIntent = PendingIntent.getActivity(
            this,
            0,
            launchIntent,
            PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE,
        )

        return Notification.Builder(this, CHANNEL_ACTIVE_SESSIONS)
            .setSmallIcon(R.mipmap.ic_launcher)
            .setContentTitle(title)
            .setContentText(body)
            .setContentIntent(pendingIntent)
            .setOngoing(true)
            .setOnlyAlertOnce(true)
            .setCategory(Notification.CATEGORY_SERVICE)
            .build()
    }

    companion object {
        const val CHANNEL_ACTIVE_SESSIONS = "ssh_active_sessions"
        const val CHANNEL_COMMAND_COMPLETION = "ssh_command_completion"
        const val FOREGROUND_NOTIFICATION_ID = 4101
        const val ACTION_UPDATE = "com.mix_code.ssh_manager.ACTION_UPDATE_FGS"
        const val ACTION_STOP = "com.mix_code.ssh_manager.ACTION_STOP_FGS"
        const val EXTRA_TITLE = "extra_title"
        const val EXTRA_BODY = "extra_body"

        private const val DEFAULT_TITLE = "Active SSH Sessions"
        private const val DEFAULT_BODY = "Maintaining active terminal connections."

        fun ensureChannels(context: Context) {
            val manager =
                context.getSystemService(Context.NOTIFICATION_SERVICE) as NotificationManager

            val activeChannel = NotificationChannel(
                CHANNEL_ACTIVE_SESSIONS,
                "Active SSH Sessions",
                NotificationManager.IMPORTANCE_LOW,
            ).apply {
                description = "Ongoing status for active SSH terminal connections."
                setShowBadge(false)
            }
            manager.createNotificationChannel(activeChannel)

            val completionChannel = NotificationChannel(
                CHANNEL_COMMAND_COMPLETION,
                "Command Completion",
                NotificationManager.IMPORTANCE_DEFAULT,
            ).apply {
                description =
                    "Alerts when a command finishes while SSH Manager is in the background."
            }
            manager.createNotificationChannel(completionChannel)
        }
    }
}
