#!/usr/bin/env python3
# -*- coding: utf-8 -*-
import re

TEXT = """香港流量卡系列
鸭聊佳 移动带号码 （已激活发货）
鸭聊佳10gb 90天～45
鸭聊佳15gb 90天～68
大中华 联通带号码（旧包装插卡激活）
大中华 10+2gb 15天无号～40
大中华 12+3gb 15天无号～48
大中华15gb 365天无号码～60
大中华 15+3gb 30天带号～76
大中华 18+3gb 180天带号～115
大中华 21+3gb 180天无号～88
大中华 25+5gb 365天无号～112
大中华 25+5gb 365天带号～132
大中华 38gb 180天带号～165
大中华68gb 180天带号～285
大中华 100gb 90天带号～400
大众电讯Mass系列
查询号码拨*#149888#查询有效期拨#1499999#
Mass年卡10gb带号～60
Mass年卡20gb带号～90
Mass年卡21gb带号～100（首21g高速流量后限速不限量）
Mass年卡30gb带号～135
Mass年卡40gb带号～165
Mass年卡60gb带号～255
Mass2年卡100gb带号～460
🐼Lucky2 熊猫多国系列（查询余量1162#）
46国年卡10gb 无号～70
4地年卡 20gb 无号～95
5地年卡40gb 无号～122
4地年卡60gb 带号码～255
20国年卡60gb 无号～230
3地年卡80gb 无号～255
3地年卡120gb 无号～395
亚太15gb365天无号码～105
全球多国年卡无限上网卡（查询余量126#）
40国年卡18gb无号～88
9国年卡28gb 无号～126（移动网络）
13国年卡38gb 无号～126（联通网络）
Mysim~38（需自行登记）
数码通16gb（8+8) 年带号～82  (111359#）
和记万能卡20g395天带号～100（##107#）
Csl 15gb年带号～92 (*109#）
和记20gb365天带号～100 （链接查号码）
香港电信18g无号～65（最新日期发货）
香港电信30g无号～100（（最新日期发货）
香港电信60g无号～192（编辑bill到+8521745678查询）
中港通25+5gb 365天 带号～115（联通电信双网络）
香港短信卡注册系列
CSLhemat黄90天～ 23 (*109#）
CSLhemat蓝90天～23 (*109#）
Abc 180天～25(1221#）
Your 90天～27 (##121#）
Your 1年～32
数码通 180天～25 (111359#）
数码通红色年卡～40（余额带48话费）
和记3g注册 180天～21（链接查号码）
和记猴子6个月～20(##107#）
外国流量卡系列
英国移动CMLink38gb年卡～175（发CHECK到10086查询本机号码）已激活
英国移动CMLink48gb 年卡～205（发CHECK到10086查询本机号码）已激活
英国移动CMLink60gb 年卡～230（发CHECK到10086查询本机号码）已激活
英国电信CTExcel 15gb年卡～ 145（套餐查询BAL 发送到 888）已激活
英国电信CTExcel 50gb年卡～ 245（套餐查询BAL 发送到 888）已激活
英国电信CTExcel 30gb180天～155（套餐查询BAL 发送到 888）已激活
英国电信CTExcel 50gb180天～205（套餐查询BAL 发送到 888）已激活
美国流量15gb年卡无号～105（支持实体/eSIM）
美国流量20gb年卡无号～118（支持实体/eSIM）
美国流量50gb180天无号～220（支持实体/eSIM）
澳门IP流量30天12gb无号～58
澳门IP流量365天15gb无号～105
澳门IP流量365天18gb无号～122
澳门IP流量180天30gb无号～185
澳门IP流量180天60gb无号～305
IOT跨国流量卡不带号码
日本～新加坡～英国～澳门～台湾～加拿大～印尼～香港～马来西亚～韩国～德国～菲律宾～（IOT跨国流量）
支持实卡或ESIM可分享热点
（卡板后面的ICCID在网页查询流量 可续费）
统一套餐 需设定APN
IOT 15gb365天~105
IOT 20gb365天~120
IOT 50gb180天~220
美国eSIM短信原生卡
美国TOP-X eSIM 100条短信通话～40
美国TOP-X eSIM 无限短信通话～85
美国Que eSIM 无限套餐～70 可指定地区（巨推荐好用）
美国Lyca  eSIM无限套餐～90（可选洲区）
美国Boom 100条短信～45（可选洲区）
美国Boom 1500条短信～60（可选洲区）
美国Boom  无限套餐～75（可选洲区）
外国保号卡系列
智利entel～85
墨西哥telcel～18（4 6 8号段）空卡板充值30张起20
墨西哥telcel～45（5号段插卡即用）
意大利OPTIMA 年卡 （号段378）～160
意大利1- Mobile 年卡 （号段377）～160
葡萄牙Lyca 3-6个月（号段92）～115
德国Variatel（号段151）～110
德国Ortel一年（号段178）～110(100#回复2查有效期回复1查余额）
英国giffgaff 3个月～22（129#）
英国giffgaff 6个月～22（文档取号码）
英国tesco 3-6个月～22（包装带号码）
英国Lyca 3-6个月～8（需2g基站使用 ）
英国Lebara 3-6个月～15（#100#取号码，需2g基站使用 ）
法国Orange6个月～120
法国Syma年卡～95（拨号148#或发送NUM到20555取号码 ，需2g基站使用 ）
美国黑红T-Mobile～120（5起发货）
美国 T-Mobile 30天～40（续费38 T-Mobile网络）
美国NCK 100条套餐～40
美国NCK 100条通话 无限短信～60
美国NCK 无限短信通话～75
美国USA 30天～40（取号129#续费38）
美国ENC 30天～50（官方激活 设置本机看号，需苹果机配合美国节点使用）
加拿大30天～40（取号129#续费38）
澳大利亚Vodafone 3个月～175（包装带号码）
摩洛哥Orange～7 (本机号码查询拨#555#，回复1再回复2，需要2g基站）
摩洛哥二次卡 ～5（10起发货）
西班牙Movistar~55（*133#查有效期）
西班牙Lebara～45（卡板有号码)
西班牙Masmovil～55
西班牙Orange～45
泰国true 10天6gb～65（日期123# 号码833#)
日本乐天～130 (卡板带号码）
荷兰Lebara～38（包装带号码需充值5欧元）
菲律宾tm～10（5张起发货）
菲律宾globe～10（5张起发货）
API网页接码（授权代理后台）
美国～香港～印度尼西亚～加拿大～英国～以色列～荷兰
可选1~3~6月延期或自动续费（余额充足自动延期）
API美国
30天～45
API香港
6个月～35
API英国
3个月～21
6个月～40
API荷兰
1个月～48
API加拿大
30天～45
API印度尼西亚
6个月～35
"""

header_map = {
    '香港流量卡系列': 1,
    '大众电讯Mass系列': 12,
    '🐼Lucky2 熊猫多国系列（查询余量1162#）': 3,
    '全球多国年卡无限上网卡（查询余量126#）': 4,
    '香港短信卡注册系列': 13,
    '外国流量卡系列': 15,
    'IOT跨国流量卡不带号码': 10,
    '美国eSIM短信原生卡': 16,
    '外国保号卡系列': 17,
    'API网页接码（授权代理后台）': 14,
}
subseries_map = {
    '鸭聊佳 移动带号码 （已激活发货）': 1,
    '大中华 联通带号码（旧包装插卡激活）': 2,
}
skip_lines = {
    '可选1~3~6月延期或自动续费（余额充足自动延期）',
    '美国～香港～印度尼西亚～加拿大～英国～以色列～荷兰',
    '日本～新加坡～英国～澳门～台湾～加拿大～印尼～香港～马来西亚～韩国～德国～菲律宾～（IOT跨国流量）',
    '支持实卡或ESIM可分享热点',
    '（卡板后面的ICCID在网页查询流量 可续费）',
    '统一套餐 需设定APN',
    '查询号码拨*#149888#查询有效期拨#1499999#',
}

current_series = None
api_country = None
products = []


def split_name_spec(name):
    # Try to extract duration/pattern into spec
    patterns = [
        r'(\d+天|\d+个月|\d+月|\d+年|年卡|180天|365天|30天|90天)',
    ]
    spec = ''
    for pat in patterns:
        m = re.search(pat, name)
        if m:
            spec = m.group(1)
            break
    return name, spec


for line in TEXT.strip().splitlines():
    line = line.strip()
    if not line:
        continue
    if line in skip_lines:
        continue
    if line in header_map:
        current_series = header_map[line]
        api_country = None
        continue
    if line in subseries_map:
        current_series = subseries_map[line]
        api_country = None
        continue
    if line in ('API美国', 'API香港', 'API英国', 'API荷兰', 'API加拿大', 'API印度尼西亚'):
        api_country = line
        continue

    m = re.search(r'[~～]\s*(\d+(?:\.\d+)?)', line)
    if not m:
        continue
    price = m.group(1)
    name_part = line[:m.start()].strip()
    remark_part = line[m.end():].strip().strip('（）()')
    if not name_part:
        continue

    series_id = current_series
    if series_id is None:
        continue
    if series_id == 4 and any(line.startswith(k) for k in ('Mysim', '数码通', '和记', 'Csl', '香港电信', '中港通')):
        series_id = 7

    if series_id == 14 and api_country:
        name_part = api_country + ' ' + name_part

    name, spec = split_name_spec(name_part)

    products.append({
        'series_id': series_id,
        'name': name,
        'spec': spec,
        'price': price,
        'remark': remark_part,
    })

# Build SQL
lines = []
lines.append('-- 新增系列（已存在则更新名称）')
lines.append('INSERT INTO `product_series` (`id`, `name`, `sort_order`) VALUES')
new_series = [(15, '外国流量卡系列'), (16, '美国eSIM短信原生卡'), (17, '外国保号卡系列')]
lines.append(',\n'.join(["(%d, '%s', %d)" % (sid, sname, sid) for sid, sname in new_series]))
lines.append('ON DUPLICATE KEY UPDATE name=VALUES(name);')
lines.append('')
lines.append('-- 商品数据（建议先执行 TRUNCATE TABLE product; 后再导入，避免重复）')
lines.append('INSERT INTO `product` (`series_id`, `name`, `spec`, `price`, `status`, `sort_order`, `remark`) VALUES')
rows = []
for i, p in enumerate(products, start=1):
    def esc(s):
        return s.replace("'", "\\'").replace('\\', '\\\\')
    n = esc(p['name'])
    s = esc(p['spec'])
    r = esc(p['remark'])
    rows.append("(%d, '%s', '%s', %s, 1, %d, '%s')" % (p['series_id'], n, s, p['price'], i, r))
lines.append(',\n'.join(rows) + ';')

with open('src/main/resources/import-kdocs-products.sql', 'w', encoding='utf-8') as f:
    f.write('\n'.join(lines))

print('Generated %d products' % len(products))
