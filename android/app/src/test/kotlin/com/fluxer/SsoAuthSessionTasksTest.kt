package com.fluxer

import android.content.Intent
import android.net.Uri
import org.junit.Assert.assertEquals
import org.junit.Assert.assertFalse
import org.junit.Assert.assertTrue
import org.junit.Test
import org.junit.runner.RunWith
import org.robolectric.RobolectricTestRunner
import org.robolectric.RuntimeEnvironment
import org.robolectric.annotation.Config

@RunWith(RobolectricTestRunner::class)
@Config(sdk = [34], application = android.app.Application::class)
class SsoAuthSessionTasksTest {
    @Test
    fun acceptsRegisteredSsoCallbackUri() {
        val callback = Uri.parse("org.openpak.community://auth/sso/callback?code=1&state=2")
        assertTrue(SsoAuthSessionTasks.isSsoCallbackUri(callback))

        val app = RuntimeEnvironment.getApplication()
        assertEquals("org.openpak.community", app.packageName)
        val intent = Intent(Intent.ACTION_VIEW, callback)
            .addCategory(Intent.CATEGORY_BROWSABLE)
            .setPackage(app.packageName)
        val activities = app.packageManager.queryIntentActivities(intent, 0)
        assertEquals(listOf(SsoCallbackActivity::class.java.name), activities.map { it.activityInfo.name })
        assertTrue(activities.single().activityInfo.exported)
    }

    @Test
    fun rejectsOtherAppsAndMalformedReturns() {
        for (link in listOf(
            "fluxer://auth/sso/callback",
            "org.openpak.staff://auth/sso/callback",
            "org.openpak.openpak://auth/sso/callback",
            "https://auth/sso/callback",
            "org.openpak.community://channels/@me",
            "org.openpak.community://auth:80/sso/callback",
            "org.openpak.community://user@auth/sso/callback",
            "org.openpak.community://auth/sso/callback/extra",
            "org.openpak.community://auth/sso/callback#fragment",
        )) {
            assertFalse(link, SsoAuthSessionTasks.isSsoCallbackUri(Uri.parse(link)))
        }
    }

    @Test
    fun matchesFlutterWebAuthManagementActivity() {
        assertTrue(
            SsoAuthSessionTasks.isSsoAuthSessionActivityClass(
                SsoAuthSessionTasks.AUTH_MANAGEMENT_ACTIVITY_CLASS,
            ),
        )
    }

    @Test
    fun ignoresAppAndPluginCallbackActivities() {
        assertFalse(
            SsoAuthSessionTasks.isSsoAuthSessionActivityClass(
                "com.fluxer.MainActivity",
            ),
        )
        assertFalse(
            SsoAuthSessionTasks.isSsoAuthSessionActivityClass(
                "com.fluxer.SsoCallbackActivity",
            ),
        )
        assertFalse(
            SsoAuthSessionTasks.isSsoAuthSessionActivityClass(
                "com.linusu.flutter_web_auth_2.CallbackActivity",
            ),
        )
        assertFalse(SsoAuthSessionTasks.isSsoAuthSessionActivityClass(null))
        assertFalse(SsoAuthSessionTasks.isSsoAuthSessionActivityClass(""))
    }
}
