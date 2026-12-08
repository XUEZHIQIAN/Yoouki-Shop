#!/usr/bin/env python3
# -*- coding: utf-8 -*-
import re, os, hashlib, subprocess, urllib.request
MYSQL="/usr/local/mysql/bin/mysql"
ARGS=[MYSQL,"-u","root","-pwanghang","--default-character-set=utf8mb4","yoouki_shop","-N","-B","-e"]
req=urllib.request.Request("https://sim.bi/", headers={"User-Agent":"Mozilla/5.0"})
html=urllib.request.urlopen(req,timeout=30).read().decode('utf-8','ignore')
pairs=re.findall(r'<img[^>]+src="(https://sim\.bi/uploads/images/[^"]+)"[^>]*alt="([^"]*)"', html)
alt2url={}
for u,a in pairs: alt2url.setdefault(a,u)
RULES=[
 (r'^Mysim','香港CSL 30天'),
 (r'数码通','香港数码通 SmarTone'),
 (r'^中港通','香港联通 25GB'),
 (r'^澳门IP','澳门电信大湾区预付卡'),
 (r'^美国Que','美国流量卡'),
 (r'^美国Lyca','德国LycaMobile预付卡'),
 (r'^美国Boom','美国Boom Mobile注册卡'),
 (r'^加拿大','加拿大Chatr预付卡'),
 (r'^西班牙Movistar','西班牙Movistar注册卡'),
 (r'^荷兰Lebara','荷兰Lebara预付卡'),
]
rows=subprocess.run(ARGS+["SELECT id,name FROM product WHERE image_url='' OR image_url IS NULL;"],capture_output=True,text=True).stdout.strip().splitlines()
updates=[]; done=set()
for line in rows:
    if '\t' not in line: continue
    pid,name=line.split('\t',1)
    for pat,altkey in RULES:
        if re.search(pat,name):
            url=next((u for a,u in alt2url.items() if altkey in a),None)
            if not url: break
            ext=os.path.splitext(url)[1] or '.png'
            local='uploads/simbi/'+hashlib.md5(url.encode()).hexdigest()+ext
            if not os.path.exists(local):
                r=urllib.request.Request(url,headers={"User-Agent":"Mozilla/5.0"})
                open(local,'wb').write(urllib.request.urlopen(r,timeout=30).read())
            updates.append("UPDATE product SET image_url='/%s' WHERE id=%s;"%(local,pid))
            done.add(pid)
            break
if updates:
    subprocess.run(ARGS[:-1]+["-e","\n".join(updates)],capture_output=True,text=True)
print("filled",len(done))
