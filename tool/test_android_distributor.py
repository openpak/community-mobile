import unittest
from pathlib import Path
import xml.etree.ElementTree as ET

from check_android_callback import ANDROID, PACKAGE
from check_android_distributor import check_distributor

SOURCE = Path(__file__).resolve().parents[1] / 'android/app/src'


class DistributorManifestTest(unittest.TestCase):
    def setUp(self):
        self.root = ET.parse(SOURCE / 'unifiedpush/AndroidManifest.xml').getroot()
        self.root.set('package', PACKAGE)
        self.root.append(ET.parse(SOURCE / 'main/AndroidManifest.xml').find('queries'))

    def test_delivery(self):
        check_distributor(ET.tostring(self.root))

    def test_missing_query(self):
        self.root.remove(self.root.find('queries'))
        with self.assertRaisesRegex(ValueError, 'discovery'):
            check_distributor(ET.tostring(self.root))

    def test_exported_service(self):
        self.root.find('application/service/intent-filter/..').set(ANDROID + 'exported', 'true')
        with self.assertRaisesRegex(ValueError, 'exported'):
            check_distributor(ET.tostring(self.root))

    def test_duplicate_handler(self):
        self.root.find('application/service').append(
            self.root.find('application/service/intent-filter'))
        with self.assertRaisesRegex(ValueError, 'only'):
            check_distributor(ET.tostring(self.root))
