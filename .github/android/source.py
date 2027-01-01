from pathlib import Path
import hashlib,subprocess,tarfile,sys
def git(d,*args):
 return subprocess.check_output(['git','-C',str(d),*args])
def tree(d,rev,prefix=''):
 r={}
 for item in git(d,'ls-tree','-r','-z',rev).split(b'\0')[:-1]:
  attr,name=item.split(b'\t',1)
  mode,kind,oid=attr.decode().split()
  path=prefix+name.decode()
  if kind=='commit':
   assert path in {'fluxer','dart_sdk'}
   r.update(tree(Path(sys.argv[1])/path,oid,path+'/'))
  else:
   assert kind=='blob'
   r[path]=(mode,oid)
 return r
repo = Path(sys.argv[1])
ref = sys.argv[2]
entries=tree(repo,ref)
count=len(entries)
f = Path(sys.argv[3])
root=f.name.removesuffix('-source.tar.gz')
with tarfile.open(f,'r|gz') as arc:
 for e in arc:
  if e.isdir():continue
  assert e.name.startswith(root+'/') and (e.isfile() or e.issym())
  path=e.name[len(root)+1:]
  mode,oid=entries.pop(path)
  data=e.linkname.encode() if e.issym() else arc.extractfile(e).read()
  assert (mode=='120000')==e.issym()
  if not e.issym():assert (mode=='100755')==bool(e.mode&0o111),path
  assert hashlib.sha1(f'blob {len(data)}\0'.encode()+data).hexdigest()==oid,path
assert not entries
print('community',ref,count,'tracked files verified',flush=True)
