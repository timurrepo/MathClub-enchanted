#!/usr/bin/env python3
"""Optional asset installer; run on an internet-connected Mac before building.
Requires Python 3, Pillow (python3 -m pip install Pillow), and ffmpeg for eagle audio.
"""
import json, urllib.request, pathlib, tempfile, subprocess, shutil, io
from PIL import Image
root=pathlib.Path(__file__).resolve().parent/'BirdWorld'/'Audio'; art=root/'Art'
def fetch(url):
 req=urllib.request.Request(url,headers={'User-Agent':'BirdWorldAssetInstaller/4.0 (local project asset import)'})
 with urllib.request.urlopen(req,timeout=90) as r:return r.read()
for asset,target in [('aerial_grass_rock','terrain_detail'),('forrest_ground_01','moss')]:
 try:
  meta=json.loads(fetch('https://api.polyhaven.com/files/'+asset)); d=meta['diff']; choice=d.get('4k') or d.get('2k') or d.get('1k'); item=choice.get('jpg') or choice.get('png'); im=Image.open(io.BytesIO(fetch(item['url']))).convert('RGB'); im.thumbnail((4096,4096)); im.save(art/(target+'.png')); im.thumbnail((512,512)); im.save(art/(target+'_low.png')); print('Installed',asset)
 except Exception as e: print('Not installed:',asset,e)
if shutil.which('ffmpeg'):
 try:
  with tempfile.TemporaryDirectory() as tmp:
   ogg=pathlib.Path(tmp)/'eagle.ogg';ogg.write_bytes(fetch('https://upload.wikimedia.org/wikipedia/commons/4/46/Golden_eagle.ogg')); out=pathlib.Path(tmp)/'call.wav'; subprocess.run(['ffmpeg','-v','error','-y','-i',str(ogg),'-ac','1','-ar','22050',str(out)],check=True);shutil.copyfile(out,root/'call.wav');print('Installed real eagle recording')
 except Exception as e:print('Eagle not installed:',e)
else: print('ffmpeg missing; original synthetic call retained')
