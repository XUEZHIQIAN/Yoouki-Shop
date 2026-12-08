#!/usr/bin/env python3
# -*- coding: utf-8 -*-
import json, urllib.request, urllib.error

BASE = "http://localhost:8080"
issues = []
def req(method, path, body=None, token=None, raw=False):
    url = BASE + path
    data = json.dumps(body).encode() if body is not None else None
    r = urllib.request.Request(url, data=data, method=method)
    r.add_header("Content-Type", "application/json")
    if token: r.add_header("Authorization", "Bearer " + token)
    try:
        with urllib.request.urlopen(r, timeout=20) as resp:
            b = resp.read()
            return resp.status, (b if raw else json.loads(b.decode()))
    except urllib.error.HTTPError as e:
        b = e.read()
        try: return e.code, json.loads(b.decode())
        except Exception: return e.code, b.decode(errors="ignore")

def check(name, cond, extra=""):
    print(("PASS " if cond else "FAIL ") + name + (" | " + str(extra) if extra else ""))
    if not cond: issues.append(name + (" | " + str(extra) if extra else ""))

# 1 admin login
st, res = req("POST", "/api/admin/login", {"username": "admin", "password": "Yoouki@2026"})
token = res.get("data", {}).get("token") if isinstance(res, dict) else None
check("admin login", st == 200 and token, st)

# 2 public products
st, res = req("GET", "/api/products")
groups = res.get("data", [])
prods = [p for g in groups for p in g.get("products", [])]
check("public products", st == 200 and len(prods) > 0, len(prods))
target = next((p for p in prods if p.get("price", 0) > 0 and (p.get("stock") is None or p["stock"] < 0)), None)
check("pick target product", target is not None, target and target["id"])
pid = target["id"]; price = float(target["price"])

# 3 create order with coupon qty2
st, res = req("POST", "/api/orders", {"productId": pid, "payMethod": "ALIPAY", "quantity": 2,
    "couponCode": "SIMSIM2026", "buyerName": "测试用户", "buyerPhone": "13800001111", "buyerAddress": "测试地址 1 号"})
od = res.get("data", {}) if isinstance(res, dict) else {}
orderNo = od.get("orderNo")
expect = round(price * 2 * 0.9, 2)
check("create order+coupon", st == 200 and orderNo and abs(float(od.get("price", 0)) - expect) < 0.01, (od.get("price"), expect))

# 4 status pending
st, res = req("GET", "/api/orders/status?orderNo=" + orderNo)
check("order status PENDING", res.get("data", {}).get("payStatus") == "PENDING", res.get("data"))

# 5 lookup by phone tail
st, res = req("POST", "/api/orders/lookup", {"orderNo": orderNo, "phone": "1111"})
check("lookup by phone tail", st == 200 and res.get("data", {}).get("orderNo") == orderNo, st)

# 6 mark paid
st, res = req("PUT", "/api/admin/orders/%s/paid" % od and "", token=token) if False else req("PUT", "/api/admin/orders/" + str(_id) if False else "/api/admin/orders/" + str(od.get("id") or 0) + "/paid", token=token)
# need order id: lookup returns full order
stl, rl = req("POST", "/api/orders/lookup", {"orderNo": orderNo, "phone": "1111"})
oid = rl.get("data", {}).get("id")
st, res = req("PUT", "/api/admin/orders/%d/paid" % oid, token=token)
check("mark paid", st == 200, st)
st, res = req("GET", "/api/orders/status?orderNo=" + orderNo)
check("status PAID after mark", res.get("data", {}).get("payStatus") == "PAID", res.get("data"))

# 7 sales_count incremented
st, res = req("GET", "/api/admin/products", token=token)
plist = res.get("data", [])
tp = next((p for p in plist if p["id"] == pid), {})
check("sales_count incremented", (tp.get("salesCount") or 0) >= 2, tp.get("salesCount"))

# 8 tracking + note
st, _ = req("PUT", "/api/admin/orders/%d/tracking" % oid, {"trackingNo": "SF1234567890"}, token)
check("save tracking", st == 200, st)
st, _ = req("PUT", "/api/admin/orders/%d/note" % oid, {"note": "E2E 测试备注"}, token)
check("save note", st == 200, st)

# 9 orders filter + export
st, res = req("GET", "/api/admin/orders?keyword=13800001111", token=token)
check("order filter by phone", st == 200 and any(o["orderNo"] == orderNo for o in res.get("data", [])), st)
st, csvb = req("GET", "/api/admin/orders/export?keyword=13800001111", token=token, raw=True)
check("export csv BOM+row", st == 200 and csvb.startswith(b"\xef\xbb\xbf") and orderNo.encode() in csvb, st)

# 10 statistics + trend + customers
st, res = req("GET", "/api/admin/orders/statistics", token=token)
check("statistics paidAmount>0", float(res.get("data", {}).get("paidAmount", 0)) > 0, res.get("data", {}).get("paidAmount"))
st, res = req("GET", "/api/admin/orders/trend?days=7", token=token)
check("trend returns list", st == 200 and isinstance(res.get("data"), list), st)
st, res = req("GET", "/api/admin/customers", token=token)
check("customers contains phone", any(c.get("phone") == "13800001111" for c in res.get("data", [])), st)

# 11 clone + batch + delete
st, res = req("POST", "/api/admin/products/%d/clone" % pid, {}, token)
clone = res.get("data", {})
check("clone product", st == 200 and clone.get("id") and clone.get("status") == 0, clone.get("id"))
cid = clone.get("id")
st, _ = req("POST", "/api/admin/products/batch-status", {"ids": [cid], "status": 1}, token)
check("batch on", st == 200, st)
st, _ = req("POST", "/api/admin/products/batch-delete", {"ids": [cid]}, token)
check("batch delete clone", st == 200, st)

# 12 series reorder + restore
st, res = req("GET", "/api/admin/series", token=token)
sids = [s["id"] for s in res.get("data", [])]
rev = list(reversed(sids))
st, _ = req("POST", "/api/admin/series/reorder", {"ids": rev}, token)
check("series reorder", st == 200, st)
st, res = req("GET", "/api/admin/series", token=token)
check("reorder applied", [s["id"] for s in res.get("data", [])] == rev, [s["id"] for s in res.get("data", [])][:3])
req("POST", "/api/admin/series/reorder", {"ids": sids}, token)  # restore

# 13 notice + article CRUD + public
st, res = req("POST", "/api/admin/notices", {"title": "E2E 公告", "content": "测试内容", "enabled": 1, "sortOrder": 99}, token)
nid = res.get("data", {}).get("id")
check("create notice", st == 200 and nid, nid)
st, res = req("GET", "/api/notices")
check("public notice shows", any(n["id"] == nid for n in res.get("data", [])), st)
st, res = req("POST", "/api/admin/articles", {"title": "E2E 文章", "summary": "摘要", "content": "<p>正文</p>", "enabled": 1}, token)
aid = res.get("data", {}).get("id")
check("create article", st == 200 and aid, aid)
st, res = req("GET", "/api/articles/%d" % aid)
check("public article detail", st == 200 and res.get("data", {}).get("title") == "E2E 文章", st)

# 14 coupon create + use + delete
st, res = req("POST", "/api/admin/coupons", {"code": "E2E50", "discountRate": 0.5, "enabled": 1}, token)
check("create coupon", st == 200, st)
st, res = req("POST", "/api/orders", {"productId": pid, "payMethod": "WECHAT", "quantity": 1,
    "couponCode": "E2E50", "buyerName": "测试2", "buyerPhone": "13800002222", "buyerAddress": "地址2"})
od2 = res.get("data", {})
check("coupon 50% applied", abs(float(od2.get("price", 0)) - round(price * 0.5, 2)) < 0.01, od2.get("price"))
st, res = req("GET", "/api/admin/coupons", token=token)
ec = next((c for c in res.get("data", []) if c["code"] == "E2E50"), None)
if ec: req("DELETE", "/api/admin/coupons/%d" % ec["id"], token=token)

# 15 stock guard
st, res = req("GET", "/api/admin/products", token=token)
tp = next(p for p in res["data"] if p["id"] == pid)
full = dict(tp); full["stock"] = 1
st, _ = req("PUT", "/api/admin/products/%d" % pid, full, token)
check("set stock=1", st == 200, st)
st, res = req("POST", "/api/orders", {"productId": pid, "payMethod": "ALIPAY", "quantity": 2,
    "buyerName": "超买", "buyerPhone": "13800003333", "buyerAddress": "地址3"})
check("stock guard rejects qty2", st != 200 or res.get("code") != 200, res.get("message"))
st, res = req("POST", "/api/orders", {"productId": pid, "payMethod": "ALIPAY", "quantity": 1,
    "buyerName": "买一", "buyerPhone": "13800003333", "buyerAddress": "地址3"})
check("stock qty1 ok", st == 200 and res.get("code") == 200, res.get("message"))
st, res = req("POST", "/api/orders", {"productId": pid, "payMethod": "ALIPAY", "quantity": 1,
    "buyerName": "再买", "buyerPhone": "13800003333", "buyerAddress": "地址3"})
check("stock 0 rejects", res.get("code") != 200, res.get("message"))
full["stock"] = -1
req("PUT", "/api/admin/products/%d" % pid, full, token)  # restore

# 16 backup + logs
st, res = req("POST", "/api/admin/backups", {}, token)
check("manual backup", st == 200 and res.get("code") == 200, res.get("data") or res.get("message"))
st, res = req("GET", "/api/admin/backups", token=token)
check("backup list", st == 200 and len(res.get("data", [])) > 0, len(res.get("data", [])))
st, res = req("GET", "/api/admin/logs?limit=20", token=token)
check("operation logs", st == 200 and len(res.get("data", [])) > 0, len(res.get("data", [])))

# 17 front pages
for page in ["/", "/blog.html", "/notice.html", "/product.html?id=%d" % pid, "/simple/index.html", "/simple/order-search.html", "/admin-x7q9k2.html"]:
    st, html = req("GET", page, raw=True)
    check("page 200 " + page, st == 200, st)

# cleanup test notice/article
if nid: req("DELETE", "/api/admin/notices/%d" % nid, token=token)
if aid: req("DELETE", "/api/admin/articles/%d" % aid, token=token)

print("\n==== ISSUES (%d) ====" % len(issues))
for i in issues: print(" -", i)
