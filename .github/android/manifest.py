import os,subprocess,sys,xml.etree.ElementTree as ET
app=sys.argv[1]
s=ET.fromstring(subprocess.check_output([os.environ['ANDROID_HOME']+'/cmdline-tools/latest/bin/apkanalyzer','manifest','print',sys.argv[2]]))
assert s.get('package')=='org.openpak.'+app
name='{http://schemas.android.com/apk/res/android}'
for tag,suffix in [('service',''),('receiver','$Receiver')]:
 node,=[n for n in s.iter(tag) if n.get(name+'name')=='org.openpak.push.OpenPakPush'+suffix]
 assert node.get(name+'exported')=='false'
 if tag=='service':assert node.get(name+'foregroundServiceType') in ['specialUse','0x40000000','1073741824']
 else:assert 'org.unifiedpush.android.distributor.REGISTER' in {a.get(name+'name') for a in node.iter('action')}
assert not any('com.google.firebase' in n.get(name+'name','') for n in s.iter())
print('PASS',app,'private provider in manifest, no Firebase component')
