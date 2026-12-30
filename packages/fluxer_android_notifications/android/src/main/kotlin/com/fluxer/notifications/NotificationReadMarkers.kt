package com.fluxer.notifications

// Shared by Flutter engines and notification actions in this Android process.
// Never retain message content or write read state to disk.
class NotificationReadMarkers {
    private val latest = LinkedHashMap<Pair<String, String>, ULong>()

    @Synchronized
    fun remember(user: String?, channel: String, message: String?) {
        if (user.isNullOrBlank() || channel.isBlank()) return
        val id = message?.toULongOrNull() ?: return
        val key = user to channel
        if (id <= (latest[key] ?: 0uL)) return
        latest.remove(key)
        latest[key] = id
        if (latest.size > 512) latest.remove(latest.keys.first())
    }

    @Synchronized
    fun covers(user: String?, channel: String?, message: String?): Boolean {
        if (user == null || channel == null) return false
        val read = latest[user to channel] ?: return false
        val id = message?.toULongOrNull() ?: return false
        return id > 0uL && id <= read
    }

    @Synchronized
    fun clear() = latest.clear()
}
