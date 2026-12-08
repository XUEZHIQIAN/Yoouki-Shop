#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""Move duration / 号段 out of product name into spec(有效期)/remark, clarify meaning."""
import re, subprocess

MYSQL = "/usr/local/mysql/bin/mysql"
ARGS = [MYSQL, "-u", "root", "-pwanghang", "--default-character-set=utf8mb4", "yoouki_shop", "-N", "-B", "-e"]

def q(sql):
    return subprocess.run(ARGS + [sql], capture_output=True, text=True).stdout

def esc(s):
    return (s or "").replace("\\", "\\\\").replace("'", "\\'")

rows = q("SELECT id, name, IFNULL(spec,''), IFNULL(remark,'') FROM product;").strip().splitlines()
updates = []
for line in rows:
    parts = line.split("\t")
    if len(parts) < 4:
        continue
    pid, name, spec, remark = parts[0], parts[1], parts[2], parts[3]
    orig_name = name
    validity = None
    m = re.search(r'(\d+)-(\d+)个月', name)
    if m:
        validity = "有效期%s-%s个月" % (m.group(1), m.group(2)); name = name.replace(m.group(0), "")
    if not validity:
        m = re.search(r'(\d+)个月', name)
        if m:
            validity = "有效期%s个月" % m.group(1); name = name.replace(m.group(0), "")
    if not validity:
        m = re.search(r'(\d+)天', name)
        if m:
            validity = "有效期%s天" % m.group(1); name = name.replace(m.group(0), "")
    if not validity:
        m = re.search(r'(\d+)年卡', name)
        if m:
            n = int(m.group(1)); validity = "有效期%d年（%d天）" % (n, n * 365); name = name.replace(m.group(0), "")
    if not validity:
        m = re.search(r'(年卡|一年|1年)', name)
        if m:
            validity = "有效期1年（365天）"; name = name.replace(m.group(0), "")
    if not validity:
        m = re.search(r'(\d+)年', name)
        if m:
            n = int(m.group(1)); validity = "有效期%d年（%d天）" % (n, n * 365); name = name.replace(m.group(0), "")
    # 号段 -> remark
    m = re.search(r'[（(]\s*号段([^）)]*)[）)]', name)
    if m:
        seg = m.group(1).strip()
        name = name.replace(m.group(0), "")
        if seg and ("号段" + seg) not in remark:
            remark = (remark + "；" if remark else "") + "号段" + seg
    # cleanup name
    name = re.sub(r'[（(]\s*[）)]', '', name)
    name = re.sub(r'\s+', ' ', name).strip().strip('·').strip()
    # spec: clarify existing duration if no validity extracted from name
    if not validity:
        mm = re.search(r'(\d+)-(\d+)个月', spec)
        if mm: validity = "有效期%s-%s个月" % (mm.group(1), mm.group(2))
        if not validity:
            mm = re.search(r'(\d+)个月', spec)
            if mm: validity = "有效期%s个月" % mm.group(1)
        if not validity:
            mm = re.search(r'(\d+)天', spec)
            if mm: validity = "有效期%s天" % mm.group(1)
        if not validity and re.search(r'年卡|一年|1年', spec):
            validity = "有效期1年（365天）"
    new_spec = validity if validity else spec
    if name != orig_name or new_spec != spec or remark != parts[3]:
        updates.append("UPDATE product SET name='%s', spec='%s', remark='%s' WHERE id=%s;" % (esc(name), esc(new_spec), esc(remark), pid))

if updates:
    subprocess.run(ARGS[:-1] + ["-e", "\n".join(updates)], capture_output=True, text=True)
print("updated:", len(updates))
