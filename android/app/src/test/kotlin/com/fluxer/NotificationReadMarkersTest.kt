package com.fluxer

import com.fluxer.notifications.NotificationReadMarkers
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
}
