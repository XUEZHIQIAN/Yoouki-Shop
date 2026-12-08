#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""Download simcardhome product images and match to local products by brand/region keywords."""
import os
import re
import hashlib
import urllib.request
import subprocess

MYSQL = "/usr/local/mysql/bin/mysql"
ARGS = [MYSQL, "-u", "root", "-pwanghang", "--default-character-set=utf8mb4", "yoouki_shop", "-N", "-B", "-e"]
OUT_DIR = "uploads/simcardhome"
os.makedirs(OUT_DIR, exist_ok=True)

# (image url, [regex patterns matched against local product name])
RULES = [
    ("https://store.simcardhome.com/uploads/images/53d58caf7055470a7ea8ef715e9c6db0.png", [r"CSLhemat"]),
    ("https://store.simcardhome.com/uploads/images/2d5db4b9953eb5e9fba48fe0a43666bb.jpeg", [r"法国Orange", r"西班牙Orange"]),
    ("https://store.simcardhome.com/uploads/images/450a6bc4949cceb45843772d9e844e67.jpeg", [r"美国流量"]),
    ("https://store.simcardhome.com/uploads/images/bcbf7c79bebb19fa0bb78d46ea415a53.jpeg", [r"澳大利亚Vodafone"]),
    ("https://store.simcardhome.com/uploads/images/15a2ee9726020dd343d512b6e1be3c66.jpeg", [r"英国tesco"]),
    ("https://store.simcardhome.com/uploads/images/97fcd1363ae0307310f19eb45de7c632.jpeg", [r"和记"]),
    ("https://store.simcardhome.com/uploads/images/74fcdb480bb3520e9326cca79f9f0965.jpeg", [r"^Csl"]),
    ("https://store.simcardhome.com/uploads/thumbs/images/53ac1cad75f2056db848fee50f3af15b.jpeg", [r"Mass"]),
    ("https://store.simcardhome.com/uploads/images/89cb88a89724adac9e2a46a6b817dead.jpeg", [r"鸭聊佳"]),
    ("https://store.simcardhome.com/uploads/images/89aa05abafcc3caa559e8b08bd42f955.jpeg", [r"英国电信CTExcel"]),
    ("https://store.simcardhome.com/uploads/images/44a267170b4b2d64f6c8917a1e64da01.jpeg", [r"日本乐天"]),
    ("https://store.simcardhome.com/uploads/images/99ea5e4b1f36676e0583c329a20c9f4e.jpeg", [r"大中华"]),
    ("https://store.simcardhome.com/uploads/images/d173379964712c91370f56943713abb4.png", [r"菲律宾tm"]),
    ("https://store.simcardhome.com/uploads/thumbs/images/dead7b0fe39fe7e5227de6b74c5c4532.jpeg", [r"泰国true"]),
    ("https://store.simcardhome.com/uploads/thumbs/images/e84d66602714f8696712ed9f06644e77.jpeg", [r"墨西哥telcel"]),
    ("https://store.simcardhome.com/uploads/thumbs/images/835391e2af2e1084c40992be2e1a8571.jpeg", [r"英国giffgaff"]),
    ("https://store.simcardhome.com/uploads/images/16c729d47b5d71f8c467f7911c801599.jpeg", [r"国年卡", r"地年卡", r"亚太15gb"]),
    ("https://store.simcardhome.com/uploads/thumbs/images/99d2fc9f12b376280b2ab260bf8705e4.jpeg", [r"^Abc"]),
    ("https://store.simcardhome.com/uploads/images/795a46da39fcd18e40eeb692e1aacf5f.png", [r"菲律宾globe"]),
    ("https://store.simcardhome.com/uploads/images/2afc845dea2e7f5dfb889c36596612bc.jpeg", [r"^IOT"]),
    ("https://store.simcardhome.com/uploads/thumbs/images/a4f4b0833b71808b48709a6093bf7f81.png", [r"美国ENC"]),
    ("https://store.simcardhome.com/uploads/images/782f5fd874e2b3b2b1c34323bb552375.jpeg", [r"香港电信"]),
    ("https://store.simcardhome.com/uploads/images/4a287aaebf4d67ce1b544b35a76fb245.jpeg", [r"^Your"]),
    ("https://store.simcardhome.com/uploads/thumbs/images/3ee7683e9db311985a8d2ed2d568287b.jpeg", [r"德国Ortel"]),
    ("https://store.simcardhome.com/uploads/thumbs/images/98e8bc989e8e296c7f95c9ccc2c5c20e.jpeg", [r"意大利1- Mobile", r"意大利OPTIMA"]),
    ("https://store.simcardhome.com/uploads/thumbs/images/79000ff9b1d18832152a226540d63d53.jpeg", [r"英国Lebara", r"西班牙Lebara"]),
    ("https://store.simcardhome.com/uploads/thumbs/images/d1f1cfc4e1294fa2dc9e50b58a7915b3.jpeg", [r"英国移动CMLink"]),
    ("https://store.simcardhome.com/uploads/images/359fd4e0730b9b9229850ec3216aaf1b.jpeg", [r"智利entel"]),
    ("https://store.simcardhome.com/uploads/images/c3175de9a8fa276f4cdcdda07b80cdc6.jpeg", [r"摩洛哥"]),
    ("https://store.simcardhome.com/uploads/images/42dd87b8701b3ecf93e6bd8eea6f3253.jpeg", [r"美国TOP-X"]),
    ("https://store.simcardhome.com/uploads/images/ca1918d35cd682a47387e1fcd9956f6e.jpeg", [r"美国 T-Mobile", r"美国黑红T-Mobile"]),
    ("https://store.simcardhome.com/uploads/images/1866ddc03bcb45296670b164f2c6faa5.png", [r"英国Lyca", r"葡萄牙Lyca"]),
]

def q(sql):
    r = subprocess.run(ARGS + [sql], capture_output=True, text=True)
    return r.stdout

def download(url):
    ext = os.path.splitext(url)[1] or ".jpg"
    name = hashlib.md5(url.encode()).hexdigest() + ext
    path = os.path.join(OUT_DIR, name)
    if not os.path.exists(path):
        req = urllib.request.Request(url, headers={"User-Agent": "Mozilla/5.0"})
        with urllib.request.urlopen(req, timeout=30) as resp, open(path, "wb") as f:
            f.write(resp.read())
    return "/uploads/simcardhome/" + name

rows = q("SELECT id, name FROM product;").strip().splitlines()
products = []
for line in rows:
    parts = line.split("\t")
    if len(parts) >= 2:
        products.append((int(parts[0]), parts[1]))

matched = 0
updates = []
for url, patterns in RULES:
    try:
        local = download(url)
    except Exception as e:
        print("FAIL download", url, e)
        continue
    for pid, pname in products:
        if any(re.search(p, pname) for p in patterns):
            updates.append("UPDATE product SET image_url='%s' WHERE id=%d;" % (local, pid))
            matched += 1

if updates:
    sql = "\n".join(updates)
    subprocess.run(ARGS[:-1] + ["-e", sql], capture_output=True, text=True)
print("products:", len(products), "matched:", matched)
