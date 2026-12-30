"""Check the merged Community test APK's UnifiedPush entry points."""

import os
from pathlib import Path
import subprocess
import sys
import xml.etree.ElementTree as ET

from check_android_callback import ANDROID, PACKAGE


def check_distributor(xml):
    root = ET.fromstring(xml)
    if root.get('package') != PACKAGE:
        raise ValueError('wrong application ID')
    name = ANDROID + 'name'
    queries = {item.get(name) for item in root.findall('queries/intent/action')}
    if 'org.unifiedpush.android.distributor.REGISTER' not in queries:
        raise ValueError('missing distributor discovery query')
    metadata = {item.get(name): item.get(ANDROID + 'value')
                for item in root.findall('application/meta-data')}
    if metadata.get('com.fluxer.PUSH_PROVIDER_FLAVOR') != 'unifiedpush':
        raise ValueError('wrong notification provider')
    services = {item.get(name): item for item in root.findall('application/service')}
    delivery = 'com.fluxer.FluxerUnifiedPushService'
    job = 'com.fluxer.FluxerUnifiedPushJobService'
    for key in (delivery, job):
        service = services.get(key)
        if (service is None or service.get(ANDROID + 'exported') != 'false'
                or service.get(ANDROID + 'enabled', 'true') != 'true'):
            raise ValueError('missing, disabled or exported notification service')
    receivers = [key for key, service in services.items()
                 if any(action.get(name) == 'org.unifiedpush.android.connector.PUSH_EVENT'
                        for action in service.findall('intent-filter/action'))]
    if receivers != [delivery]:
        raise ValueError('expected only the Community notification service')
    if services[job].get(ANDROID + 'permission') != 'android.permission.BIND_JOB_SERVICE':
        raise ValueError('missing background job permission')


if __name__ == '__main__':
    analyzer = Path(os.environ['ANDROID_HOME']) / 'cmdline-tools/latest/bin/apkanalyzer'
    check_distributor(subprocess.check_output([analyzer, 'manifest', 'print', sys.argv[1]]))
    print('PASS packaged Community distributor discovery and background services')
