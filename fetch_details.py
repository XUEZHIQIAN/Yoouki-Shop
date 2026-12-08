#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""Copy product descriptions from simcardhome, rebrand to qiuye.fun, store into product.detail."""
import re, json, subprocess, urllib.request

MYSQL = "/usr/local/mysql/bin/mysql"
ARGS = [MYSQL, "-u", "root", "-pwanghang", "--default-character-set=utf8mb4", "yoouki_shop", "-N", "-B", "-e"]

def get(url):
    req = urllib.request.Request(url, headers={"User-Agent": "Mozilla/5.0"})
    return urllib.request.urlopen(req, timeout=30).read().decode("utf-8", "ignore")

# sim name substring -> our product name regexes
MAP = [
    ("鸭聊佳", [r"鸭聊佳"]),
    ("Hemat", [r"CSLhemat"]),
    ("大众", [r"Mass"]),
    ("Lucky2", [r"国年卡", r"地年卡", r"亚太15gb"]),
    ("联通", [r"大中华"]),
    ("Your", [r"^Your"]),
    ("CSL", [r"^Csl"]),
    ("3｜", [r"和记"]),
    ("电信", [r"香港电信"]),
    ("giffgaff", [r"英国giffgaff"]),
    ("CTExcel", [r"英国电信CTExcel"]),
    ("CMLink", [r"英国移动CMLink"]),
    ("Telcel", [r"墨西哥telcel"]),
    ("True", [r"泰国true"]),
    ("Rakuten", [r"日本乐天"]),
    ("TM", [r"菲律宾tm"]),
    ("Globe", [r"菲律宾globe"]),
    ("Orange", [r"法国Orange", r"摩洛哥Orange", r"西班牙Orange"]),
    ("Lebara", [r"英国Lebara", r"西班牙Lebara"]),
    ("Lyca", [r"英国Lyca", r"葡萄牙Lyca"]),
    ("Ortel", [r"德国Ortel"]),
    ("1Mobile", [r"意大利1- Mobile", r"意大利OPTIMA"]),
    ("Vodafone", [r"澳大利亚Vodafone"]),
    ("Entel", [r"智利entel"]),
    ("ENC", [r"美国ENC"]),
    ("TOP-", [r"美国TOP-X"]),
    ("Tmobile", [r"美国 T-Mobile", r"美国黑红T-Mobile"]),
    ("T-Mobile", [r"美国 T-Mobile", r"美国黑红T-Mobile"]),
    ("abc", [r"^Abc"]),
    ("物联网", [r"^IOT"]),
    ("流量卡｜原生", [r"美国流量"]),
]

def rebrand(html):
    html = re.sub(r'https?://(?:shop|store|www)\.simcardhome\.com[^\s"\'<>]*', 'https://qiuye.fun', html)
    html = re.sub(r'https?://t\.me/simcardhome\w*', 'https://qiuye.fun', html)
    html = html.replace("simcardhome", "qiuye.fun").replace("SIM卡之家", "qiuye.fun")
    html = re.sub(r'©[^<\n]*', '© qiuye.fun', html)
    return html

listing = get("https://shop.simcardhome.com/")
m = re.search(r'"itemListElement":\s*(\[.*?\])\s*}', listing, re.S)
items = []
if m:
    try:
        arr = json.loads(m.group(1))
        items = [(it.get("url", ""), it.get("name", "")) for it in arr]
    except Exception:
        items = []
if not items:
    items = re.findall(r'"url":"(https://shop\.simcardhome\.com/buy/\d+)","name":"([^"]+)"', listing)

rows = subprocess.run(ARGS + ["SELECT id, name FROM product;"], capture_output=True, text=True).stdout.strip().splitlines()
products = [(int(l.split("\t")[0]), l.split("\t")[1]) for l in rows if "\t" in l]

updates = []
done = set()
for url, name in items:
    keys = [pats for sub, pats in MAP if sub in name]
    if not keys:
        continue
    if url in done:
        continue
    done.add(url)
    try:
        page = get(url)
    except Exception:
        continue
    i = page.find('id="description-tab-pane"')
    if i < 0:
        continue
    a = page.find("<article", i)
    b = page.find("</article>", a)
    if a < 0 or b < 0:
        continue
    inner = page[a:b]
    inner = re.sub(r'^<article[^>]*>', '', inner)
    inner = rebrand(inner).strip()
    if not inner:
        continue
    for pats in keys:
        for pid, pname in products:
            if any(re.search(p, pname) for p in pats):
                esc = inner.replace("\\", "\\\\").replace("'", "\\'")
                updates.append("UPDATE product SET detail='%s' WHERE id=%d;" % (esc, pid))

if updates:
    subprocess.run(ARGS[:-1] + ["-e", "\n".join(updates)], capture_output=True, text=True)
print("sim items:", len(items), "fetched:", len(done), "updates:", len(updates))
