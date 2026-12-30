import unittest
from unittest.mock import patch

from check_android_callback import ACTIVITY, PACKAGE, check_device, check_manifest

FILTER = f"""<intent-filter>
<action android:name="android.intent.action.VIEW"/>
<category android:name="android.intent.category.DEFAULT"/>
<category android:name="android.intent.category.BROWSABLE"/>
<data android:scheme="{PACKAGE}" android:host="auth" android:path="/sso/callback"/>
</intent-filter>"""
XML = f"""<manifest xmlns:android="http://schemas.android.com/apk/res/android" package="{PACKAGE}">
<application><activity android:name="{ACTIVITY}" android:exported="true">
{FILTER}</activity></application></manifest>"""


class CallbackTest(unittest.TestCase):
    def test_exact_filter(self):
        check_manifest(XML)

    def test_invalid_filters(self):
        for invalid in (
            XML.replace('android:exported="true"', 'android:exported="false"'),
            XML.replace('android:path=', 'android:pathPrefix='),
            XML.replace('android:host="auth"', 'android:host="other"'),
            XML.replace('android:scheme="' + PACKAGE, 'android:scheme="fluxer'),
            XML.replace('BROWSABLE', 'OTHER'),
            XML.replace(ACTIVITY, 'other.Class'),
            XML.replace(FILTER, FILTER * 2),
            XML.replace('</intent-filter>', '<data android:host="other"/></intent-filter>'),
        ):
            with self.subTest(xml=invalid), self.assertRaises(ValueError):
                check_manifest(invalid)

    @patch("subprocess.check_output")
    def test_device_query(self, query):
        expected = f"{PACKAGE}/{ACTIVITY}"
        query.side_effect = [expected, "No activities found"]
        check_device("adb")
        for call in query.call_args_list:
            self.assertIn("query-activities", call.args[0])
            self.assertNotIn("-p", call.args[0])
        for results in ([""], [expected + "\nother/App"], [expected, expected]):
            query.side_effect = results
            with self.assertRaises(ValueError):
                check_device("adb")


if __name__ == "__main__":
    unittest.main()
