package com.fluxer

import com.fluxer.notifications.NotificationReadMarkers
import com.fluxer.notifications.ReadMarkerStore
import org.junit.Assert.assertFalse
import org.junit.Assert.assertTrue
import org.junit.Test

class NotificationReadMarkersTest {
    @Test
    fun delayedAlertsUseOnlyTheRecipientsHighestReadMessage() {
        val markers = NotificationReadMarkers()
        markers.remember("A", "42", "100")
        markers.remember("A", "42", "9")
        markers.remember("A", "42", null)
        assertTrue(markers.covers("A", "42", "99"))
        assertTrue(markers.covers("A", "42", "100"))
        assertFalse(markers.covers("A", "42", "101"))
        assertFalse(markers.covers("B", "42", "99"))
        assertFalse(markers.covers("A", "43", "99"))
        assertFalse(markers.covers("A", "42", "invalid"))
        markers.clear()
        assertFalse(markers.covers("A", "42", "99"))
    }

    @Test
    fun evictsOldestAndSupportsUnsignedSnowflakes() {
        val markers = NotificationReadMarkers()
        for (i in 1..513) markers.remember("A", i.toString(), "9223372036854775808")
        assertFalse(markers.covers("A", "1", "1"))
        assertTrue(markers.covers("A", "2", "9223372036854775807"))
    }

    private class Store : ReadMarkerStore {
        var data: ByteArray? = null
        var unavailable = false
        override fun load(): ByteArray? = data
        override fun save(data: ByteArray) {
            check(!unavailable)
            this.data = data
        }
        override fun clear() { data = null }
    }

    @Test
    fun restartKeepsHighestReadAndSeparatesAccountsAndChannels() {
        val store = Store()
        val first = NotificationReadMarkers(store)
        first.remember("A", "42", "18446744073709551615")
        first.remember("B", "42", "100")
        val restarted = NotificationReadMarkers(store)
        restarted.remember("B", "42", "99")
        assertTrue(restarted.covers("A", "42", "18446744073709551615"))
        assertTrue(restarted.covers("B", "42", "100"))
        assertFalse(restarted.covers("B", "42", "101"))
        assertFalse(restarted.covers("A", "43", "100"))
        restarted.clear()
        assertFalse(NotificationReadMarkers(store).covers("A", "42", "1"))
    }

    @Test
    fun unreadableCacheAndFailedWriteDoNotBlockDelivery() {
        val store = Store()
        NotificationReadMarkers(store).remember("A", "42", "250")
        store.data = store.data!!.dropLast(1).toByteArray()
        val empty = NotificationReadMarkers(store)
        assertFalse(empty.covers("A", "42", "100"))
        store.unavailable = true
        empty.remember("A", "42", "150")
        assertTrue(empty.covers("A", "42", "150"))
        assertFalse(empty.covers("A", "42", "151"))
    }
}
