#!/usr/bin/env python3
# -*- coding: utf-8 -*-
import json, urllib.request, urllib.error
BASE="http://localhost:8080"; issues=[]
def req(m,p,b=None,t=None,raw=False):
    d=json.dumps(b).encode() if b is not None else None
    r=urllib.request.Request(BASE+p,data=d,method=m); r.add_header("Content-Type","application/json")
    if t: r.add_header("Authorization","Bearer "+t)
    try:
        with urllib.request.urlopen(r,timeout=20) as resp:
            bb=resp.read(); return resp.status,(bb if raw else json.loads(bb.decode()))
    except urllib.error.HTTPError as e:
        bb=e.read()
        try: return e.code,json.loads(bb.decode())
        except Exception: return e.code,bb.decode(errors="ignore")
def ck(n,c,x=""):
    print(("PASS " if c else "FAIL ")+n+((" | "+str(x)) if x else ""))
    if not c: issues.append(n)
st,res=req("POST","/api/admin/login",{"username":"admin","password":"Yoouki@2026"}); tok=res["data"]["token"]
st,res=req("GET","/api/products"); prods=[p for g in res["data"] for p in g["products"]]
pid=prods[0]["id"]; price=float(prods[0]["price"])
# two orders for batch
oids=[]
for i in range(2):
    st,res=req("POST","/api/orders",{"productId":pid,"payMethod":"ALIPAY","quantity":1,"buyerName":"批量测试","buyerPhone":"1390000%04d"%i,"buyerAddress":"addr"})
    o=res["data"]; stl,rl=req("POST","/api/orders/lookup",{"orderNo":o["orderNo"],"phone":"1390000%04d"%i}); oids.append(rl["data"]["id"])
st,res=req("GET","/api/admin/orders/pending-count",t=tok); ck("pending-count",res["data"]>=2,res["data"])
st,_=req("POST","/api/admin/orders/batch-paid",{"ids":oids},tok); ck("batch-paid",st==200,st)
st,res=req("GET","/api/admin/orders?keyword=1390000",t=tok)
mine=[o for o in res["data"] if o["id"] in oids]
ck("batch paid status",len(mine)==2 and all(o["payStatus"]=="PAID" and o["paidTime"] for o in mine),len(mine))
st,_=req("PUT","/api/admin/orders/%d/refund"%oids[0],t=tok); ck("refund",st==200,st)
st,res=req("GET","/api/admin/orders?keyword=13900000000",t=tok)
ck("refunded status+time",res["data"][0]["payStatus"]=="REFUNDED" and res["data"][0]["refundedTime"],res["data"][0]["payStatus"])
st,res=req("GET","/api/admin/orders/statistics",t=tok); ck("refundedAmount>0",float(res["data"]["refundedAmount"])>0,res["data"]["refundedAmount"])
st,_=req("PUT","/api/admin/orders/%d/tracking"%oids[1],{"trackingNo":"SF999"},tok)
st,res=req("GET","/api/admin/orders?keyword=13900000001",t=tok); ck("shippedTime set",bool(res["data"][0]["shippedTime"]),res["data"][0].get("shippedTime"))
st,_=req("POST","/api/admin/orders/batch-cancel",{"ids":[oids[1]]},tok); ck("batch-cancel",st==200,st)
# product batch price + reorder + export/import + qr
st,res=req("GET","/api/admin/products",t=tok); plist=res["data"]; p0=plist[0]
st,_=req("POST","/api/admin/products/batch-price",{"ids":[p0["id"]],"mode":"add","value":1},tok); ck("batch-price add",st==200,st)
st,res=req("GET","/api/admin/products",t=tok); np=next(p for p in res["data"] if p["id"]==p0["id"]); ck("price+1",float(np["price"])==float(p0["price"])+1,(p0["price"],np["price"]))
req("POST","/api/admin/products/batch-price",{"ids":[p0["id"]],"mode":"add","value":-1},tok)
st,_=req("POST","/api/admin/products/reorder",{"ids":[p["id"] for p in plist]},tok); ck("product reorder",st==200,st)
st,csvb=req("GET","/api/admin/products/export",t=tok,raw=True); ck("product export",st==200 and csvb.startswith(b"\xef\xbb\xbf"),st)
st,res=req("POST","/api/admin/products/import",{"content":"名称,规格,价格,系列id,库存,备注\nE2E导入卡,30天,9.9,%d,-1,imported\n"%p0["seriesId"]},tok)
ck("product import",st==200 and res["data"]==1,res.get("data"))
st,res=req("GET","/api/admin/products",t=tok); imp=next((p for p in res["data"] if p["name"]=="E2E导入卡"),None)
ck("imported exists",imp is not None)
if imp: req("DELETE","/api/admin/products/%d"%imp["id"],t=tok)
st,qr=req("GET","/api/products/%d/qr"%pid,raw=True); ck("qr png",st==200 and qr[:8]==b"\x89PNG\r\n\x1a\n",st)
# coupon limits
st,res=req("POST","/api/admin/coupons",{"code":"E2ELIM","discountRate":0.9,"maxUses":1,"minAmount":1000,"enabled":1},t=tok); ck("coupon create limits",st==200,st)
st,res=req("POST","/api/orders",{"productId":pid,"payMethod":"ALIPAY","quantity":1,"couponCode":"E2ELIM","buyerName":"门槛","buyerPhone":"13911110000","buyerAddress":"a"})
ck("coupon minAmount rejects",res.get("code")!=200,res.get("message"))
st,res=req("GET","/api/admin/coupons",t=tok); ec=next(c for c in res["data"] if c["code"]=="E2ELIM")
req("PUT","/api/admin/coupons/%d"%ec["id"],{"code":"E2ELIM","discountRate":0.9,"maxUses":1,"minAmount":0,"enabled":1},tok)
st,res=req("POST","/api/orders",{"productId":pid,"payMethod":"ALIPAY","quantity":1,"couponCode":"E2ELIM","buyerName":"一次","buyerPhone":"13911110001","buyerAddress":"a"})
ck("coupon 1st use ok",res.get("code")==200,res.get("message"))
st,res=req("POST","/api/orders",{"productId":pid,"payMethod":"ALIPAY","quantity":1,"couponCode":"E2ELIM","buyerName":"二次","buyerPhone":"13911110002","buyerAddress":"a"})
ck("coupon maxUses rejects",res.get("code")!=200,res.get("message"))
req("DELETE","/api/admin/coupons/%d"%ec["id"],t=tok)
# sale price
full=dict(p0); full["salePrice"]=1.0; full["saleStart"]=None; full["saleEnd"]=None
st,_=req("PUT","/api/admin/products/%d"%pid,full,tok); ck("set salePrice",st==200,st)
st,res=req("POST","/api/orders",{"productId":pid,"payMethod":"ALIPAY","quantity":1,"buyerName":"折扣","buyerPhone":"13911110003","buyerAddress":"a"})
ck("sale price used",float(res["data"]["price"])==1.0,res["data"]["price"])
full["salePrice"]=None; req("PUT","/api/admin/products/%d"%pid,full,tok)
# settings auto_off
st,_=req("PUT","/api/admin/settings",{"autoOff":"1"},tok); ck("set auto_off",st==200,st)
st,res=req("GET","/api/admin/settings",t=tok); ck("auto_off read",res["data"]["autoOff"]=="1",res["data"])
req("PUT","/api/admin/settings",{"autoOff":"0"},tok)
# error pages
st,h=req("GET","/no-such-page-xyz",raw=True)
if isinstance(h,bytes): h=h.decode(errors="ignore")
ck("404 page",st==404 and "404" in h,st)
print("\n==== ISSUES (%d) ===="%len(issues))
for i in issues: print(" -",i)
