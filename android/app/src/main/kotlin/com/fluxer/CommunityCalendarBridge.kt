package com.fluxer

import android.content.ActivityNotFoundException
import android.content.Intent
import android.provider.CalendarContract
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

// Let the player review and save a draft in their calendar. No calendar access.
class CommunityCalendarBridge(private val activity: MainActivity) {
    fun register(engine: FlutterEngine) {
        MethodChannel(
            engine.dartExecutor.binaryMessenger,
            "org.openpak.community/calendar",
        ).setMethodCallHandler { call, result ->
            if (call.method != "draft") {
                result.notImplemented()
                return@setMethodCallHandler
            }
            val title = call.argument<String>("title")?.trim().orEmpty()
            val game = call.argument<String>("game")?.trim().orEmpty()
            val start = call.argument<Number>("start")?.toLong()
            val end = call.argument<Number>("end")?.toLong()
            if (title.length !in 1..512 || game.length !in 1..256 || start == null ||
                end == null || end <= start || end <= System.currentTimeMillis()
            ) {
                result.success(false)
                return@setMethodCallHandler
            }
            val draft = Intent(Intent.ACTION_INSERT, CalendarContract.Events.CONTENT_URI).apply {
                putExtra(CalendarContract.Events.TITLE, title)
                putExtra(CalendarContract.Events.DESCRIPTION, "OpenPak Community · $game")
                putExtra(CalendarContract.EXTRA_EVENT_BEGIN_TIME, start)
                putExtra(CalendarContract.EXTRA_EVENT_END_TIME, end)
            }
            try {
                activity.startActivity(draft)
                result.success(true)
            } catch (_: ActivityNotFoundException) {
                result.success(false)
            } catch (_: SecurityException) {
                result.success(false)
            }
        }
    }
}
