package com.fluxer.notifications

import java.io.ByteArrayOutputStream
import java.io.DataInputStream
import java.io.DataOutputStream

interface ReadMarkerStore {
    fun load(): ByteArray?
    fun save(data: ByteArray)
    fun clear()
}

// One owner across Flutter engines and notification actions. Only the
// account, channel and highest acknowledged message IDs enter the cache.
class NotificationReadMarkers(private val store: ReadMarkerStore? = null) {
    private val latest = LinkedHashMap<Pair<String, String>, ULong>()

    init {
        try {
            store?.load()?.let { bytes ->
                val input = DataInputStream(bytes.inputStream())
                val count = input.readInt()
                require(count in 0..512)
                repeat(count) {
                    val key = input.readUTF() to input.readUTF()
                    latest[key] = input.readLong().toULong()
                }
                require(input.read() == -1)
            }
        } catch (_: Exception) {
            // An unavailable key or damaged cache must not break delivery.
            latest.clear()
        }
    }

    private fun persist() {
        if (store == null) return
        try {
            val bytes = ByteArrayOutputStream()
            DataOutputStream(bytes).use { output ->
                output.writeInt(latest.size)
                for ((key, id) in latest) {
                    output.writeUTF(key.first)
                    output.writeUTF(key.second)
                    output.writeLong(id.toLong())
                }
            }
            store.save(bytes.toByteArray())
        } catch (_: Exception) {
            // Keep the in-process marker if storage is unavailable.
        }
    }

    @Synchronized
    fun remember(user: String?, channel: String, message: String?) {
        if (user.isNullOrBlank() || channel.isBlank() || user.length > 20 || channel.length > 20) return
        val id = message?.toULongOrNull() ?: return
        val key = user to channel
        if (id <= (latest[key] ?: 0uL)) return
        latest.remove(key)
        latest[key] = id
        if (latest.size > 512) latest.remove(latest.keys.first())
        persist()
    }

    @Synchronized
    fun covers(user: String?, channel: String?, message: String?): Boolean {
        if (user == null || channel == null) return false
        val read = latest[user to channel] ?: return false
        val id = message?.toULongOrNull() ?: return false
        return id > 0uL && id <= read
    }

    @Synchronized
    fun clear() {
        latest.clear()
        store?.clear()
    }
}
