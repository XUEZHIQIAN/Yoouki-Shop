-- 系列
INSERT INTO `product_series` (`id`,`name`,`sort_order`) VALUES
(1,'香港流量卡系列',14),
(2,'联通大中华套餐',1),
(3,'Lucky2多国系列',2),
(4,'全球多国年卡无限上网卡',3),
(5,'香港5G移动 IP带号码',4),
(6,'香港5G联通 IP带号码',5),
(7,'香港本地卡',6),
(8,'英国流量卡系列',7),
(9,'美国流量卡系列',8),
(10,'IOT跨国流量卡',9),
(11,'美国TOP-X eSIM',10),
(12,'大众电讯Mass系列',11),
(13,'香港短信卡注册系列',12),
(14,'API网页接码',16),
(15,'外国流量卡系列',13),
(16,'美国eSIM短信原生卡',15),
(17,'外国保号卡系列',0)
ON DUPLICATE KEY UPDATE name=VALUES(name), sort_order=VALUES(sort_order);

-- 商品（建议先 TRUNCATE TABLE product; 再导入）
INSERT INTO `product` (`id`,`series_id`,`name`,`spec`,`price`,`status`,`sort_order`,`remark`,`image_url`,`detail`,`stock`,`sales_count`) VALUES
(1,1,'鸭聊佳10gb','有效期90天',95.00,1,1,'','/uploads/simcardhome/67f9ceb04a851505ade73b3e177666cd.jpeg','<div class="row">
                <div style="border: 1px solid #ccc; border-radius: 12px; padding: 12px;">
<div style="background-color: #1976d2; color: #fff; text-shadow: 1px 1px 2px #000; border-radius: 6px; padding: 6px; margin-bottom: 10px;">📶 运营商介绍</div>
<p style="margin: 0 0 12px 0;">鸭聊佳是中国移动香港推出的预付费数据卡品牌，专为跨境用户设计，提供便捷的流量服务，适用于中国内地及澳门。</p>
<div style="background-color: #388e3c; color: #fff; text-shadow: 1px 1px 2px #000; border-radius: 6px; padding: 6px; margin-bottom: 10px;">✨ 产品亮点</div>
<p style="margin: 0 0 12px 0;">• 插卡即用，无需进行实名登记；<br />• 支持5G/4G/3G网络，覆盖中国内地及澳门；<br />• 15GB高速数据，用完后需重新申请数据套餐；<br />• 有效期365天，配备香港号；<br />• 支持数据共享至其他设备；<br />• 支持接收短信服务。</p>
<div style="background-color: #fbc02d; color: #fff; text-shadow: 1px 1px 2px #000; border-radius: 6px; padding: 6px; margin-bottom: 10px;">💳 卡内包含</div>
<p style="margin: 0 0 12px 0;">• 数据：15GB高速流量，用完后需重新申请数据套餐；</p>
<div style="background-color: #d32f2f; color: #fff; text-shadow: 1px 1px 2px #000; border-radius: 6px; padding: 6px; margin-bottom: 10px;">🔒 中国保号说明</div>
<p style="margin: 0 0 12px 0;">若需长期使用，请按如下充值并订购：<br />中国内地及香港共用数据组合 HK$158/15GB/365日。<br />中国内地及香港共用数据组合 HK$228/25GB/180日。<br />中国内地及香港共用数据组合 HK$308/35GB/180日。</p>
<div style="background-color: #0288d1; color: #fff; text-shadow: 1px 1px 2px #000; border-radius: 6px; padding: 6px; margin-bottom: 10px;">🌐 中国/香港漫游资费</div>
<p style="margin: 0 0 12px 0;"><strong>流量资费</strong><br />• 中国内地：15GB高速流量，用完后需重新申请数据套餐；<br /><strong>通话资费</strong><br />• 不支持；<br /><strong>短信资费</strong><br />• 收取短信：免费。</p>
<div style="background-color: #7b1fa2; color: #fff; text-shadow: 1px 1px 2px #000; border-radius: 6px; padding: 6px; margin-bottom: 10px;">📝 实名登记要求</div>
<p style="margin: 0 0 12px 0;">此卡中国境内使用无需实名登记。</p>
<div style="background-color: #388e3c; color: #fff; text-shadow: 1px 1px 2px #000; border-radius: 6px; padding: 6px; margin-bottom: 10px;">🔄 充值及自助服务</div>
<p style="margin: 0 0 12px 0;">此卡为固定套餐数据卡，如需更多数据或延长使用时间，请按以上 中国保号说明 进行续订。查询余额代码：*#130#。</p>
<div style="background-color: #e53935; color: #fff; text-shadow: 1px 1px 2px #000; border-radius: 6px; padding: 6px; margin-bottom: 10px;">⚠️ 免责声明</div>
<p style="margin: 0 0 12px 0;">本信息仅供参考，可能因未及时更新而包含错误。实际资费与功能请以中国移动香港官方公告及系统显示为准。</p>
<div style="background-color: #00897b; color: #fff; text-shadow: 1px 1px 2px #000; border-radius: 6px; padding: 6px;">📢 转载说明</div>
<p style="margin: 0;">本文内容仅限于内部交流，如需转载请注明出处：store.qiuye.fun.com。</p>
</div>
              </div>',-1,0),
(2,1,'鸭聊佳15gb','有效期90天',118.00,1,2,'','/uploads/simcardhome/67f9ceb04a851505ade73b3e177666cd.jpeg','<div class="row">
                <div style="border: 1px solid #ccc; border-radius: 12px; padding: 12px;">
<div style="background-color: #1976d2; color: #fff; text-shadow: 1px 1px 2px #000; border-radius: 6px; padding: 6px; margin-bottom: 10px;">📶 运营商介绍</div>
<p style="margin: 0 0 12px 0;">鸭聊佳是中国移动香港推出的预付费数据卡品牌，专为跨境用户设计，提供便捷的流量服务，适用于中国内地及澳门。</p>
<div style="background-color: #388e3c; color: #fff; text-shadow: 1px 1px 2px #000; border-radius: 6px; padding: 6px; margin-bottom: 10px;">✨ 产品亮点</div>
<p style="margin: 0 0 12px 0;">• 插卡即用，无需进行实名登记；<br />• 支持5G/4G/3G网络，覆盖中国内地及澳门；<br />• 15GB高速数据，用完后需重新申请数据套餐；<br />• 有效期365天，配备香港号；<br />• 支持数据共享至其他设备；<br />• 支持接收短信服务。</p>
<div style="background-color: #fbc02d; color: #fff; text-shadow: 1px 1px 2px #000; border-radius: 6px; padding: 6px; margin-bottom: 10px;">💳 卡内包含</div>
<p style="margin: 0 0 12px 0;">• 数据：15GB高速流量，用完后需重新申请数据套餐；</p>
<div style="background-color: #d32f2f; color: #fff; text-shadow: 1px 1px 2px #000; border-radius: 6px; padding: 6px; margin-bottom: 10px;">🔒 中国保号说明</div>
<p style="margin: 0 0 12px 0;">若需长期使用，请按如下充值并订购：<br />中国内地及香港共用数据组合 HK$158/15GB/365日。<br />中国内地及香港共用数据组合 HK$228/25GB/180日。<br />中国内地及香港共用数据组合 HK$308/35GB/180日。</p>
<div style="background-color: #0288d1; color: #fff; text-shadow: 1px 1px 2px #000; border-radius: 6px; padding: 6px; margin-bottom: 10px;">🌐 中国/香港漫游资费</div>
<p style="margin: 0 0 12px 0;"><strong>流量资费</strong><br />• 中国内地：15GB高速流量，用完后需重新申请数据套餐；<br /><strong>通话资费</strong><br />• 不支持；<br /><strong>短信资费</strong><br />• 收取短信：免费。</p>
<div style="background-color: #7b1fa2; color: #fff; text-shadow: 1px 1px 2px #000; border-radius: 6px; padding: 6px; margin-bottom: 10px;">📝 实名登记要求</div>
<p style="margin: 0 0 12px 0;">此卡中国境内使用无需实名登记。</p>
<div style="background-color: #388e3c; color: #fff; text-shadow: 1px 1px 2px #000; border-radius: 6px; padding: 6px; margin-bottom: 10px;">🔄 充值及自助服务</div>
<p style="margin: 0 0 12px 0;">此卡为固定套餐数据卡，如需更多数据或延长使用时间，请按以上 中国保号说明 进行续订。查询余额代码：*#130#。</p>
<div style="background-color: #e53935; color: #fff; text-shadow: 1px 1px 2px #000; border-radius: 6px; padding: 6px; margin-bottom: 10px;">⚠️ 免责声明</div>
<p style="margin: 0 0 12px 0;">本信息仅供参考，可能因未及时更新而包含错误。实际资费与功能请以中国移动香港官方公告及系统显示为准。</p>
<div style="background-color: #00897b; color: #fff; text-shadow: 1px 1px 2px #000; border-radius: 6px; padding: 6px;">📢 转载说明</div>
<p style="margin: 0;">本文内容仅限于内部交流，如需转载请注明出处：store.qiuye.fun.com。</p>
</div>
              </div>',-1,0),
(3,2,'大中华 10+2gb 无号','有效期15天',90.00,1,3,'','/uploads/simcardhome/925c2559a6fa1dbcb13b5b004d974b8c.jpeg','<div class="row">
                <p><img style="display: block; margin-left: auto; margin-right: auto;" src="https://www.cuniq.com/pc-static/banner/pc/20240510_czk.jpg" alt="" width="1000" height="194" /></p>
<div style="border: 2px solid #666; border-radius: 16px; padding: 20px; background: none; max-width: 980px; margin: 0 auto;"><!-- 1. 产品介绍 -->
<div style="background: #2c3e50; color: #fff; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">📡 产品介绍 &mdash; 中国内地及澳门90日上网卡（100GB）</div>
<div class="tm-card"><strong>中国内地及澳门 90日上网卡</strong> 提供 5G/4G 流动数据服务，适合长期出行或备用使用。启用后可使用 90 日。</div>
<!-- 2. 套餐详情 -->
<div style="background: #34495e; color: #fff; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">✨ 套餐详情</div>
<div class="tm-card">&bull; 高速数据：100GB（5G/4G 网络）<br />&bull; 可用日数：90 日（启用日起至第 90 日香港时间 23:59）<br />&bull; 覆盖地区：中国内地及澳门<br />&bull; 话音/短信：配备香港号，仅可接收短信<br />&bull; SIM 类型：Nano、Micro、Normal 三合一设计，适合各款手机。</div>
<!-- 3. 增值规则 -->
<div style="background: #16a085; color: #fff; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">🔄 增值规则</div>
<div class="tm-card">&bull; 此 SIM 卡<strong>不可增值</strong><br />&bull; 当 90 日有效期到期或数据用完时，数据功能会被暂停<br />&bull; 未用完的流量作废，无法延长或叠加。</div>
<!-- 4. 使用说明 -->
<div style="background: #8e44ad; color: #fff; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">📱 使用说明</div>
<div class="tm-card">&bull; 启用后立即生效，有效期 90 日<br />&bull; 数据用完或到期后不可增值，需重新购买新卡。</div>
<!-- 5. 注意事项 -->
<div style="background: #2980b9; color: #fff; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">📎 注意事项</div>
<div class="tm-card">&bull; 上网请务必开启设备里的数据漫游开关<br />&bull; 超过有效期无法恢复<br />&bull; 免登记即插即用。</div>
<!-- 6. 免责声明 -->
<div style="background: #c0392b; color: #fff; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">⚠️ 免责声明</div>
<div class="tm-card">本文为整理版介绍，可能因时效性包含错误。实际套餐、资费与条款请以&nbsp;<strong>运营商官网公告</strong> 为准。</div>
</div>
              </div>',-1,0),
(4,2,'大中华 12+3gb 无号','有效期15天',98.00,1,4,'','/uploads/simcardhome/925c2559a6fa1dbcb13b5b004d974b8c.jpeg','<div class="row">
                <p><img style="display: block; margin-left: auto; margin-right: auto;" src="https://www.cuniq.com/pc-static/banner/pc/20240510_czk.jpg" alt="" width="1000" height="194" /></p>
<div style="border: 2px solid #666; border-radius: 16px; padding: 20px; background: none; max-width: 980px; margin: 0 auto;"><!-- 1. 产品介绍 -->
<div style="background: #2c3e50; color: #fff; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">📡 产品介绍 &mdash; 中国内地及澳门90日上网卡（100GB）</div>
<div class="tm-card"><strong>中国内地及澳门 90日上网卡</strong> 提供 5G/4G 流动数据服务，适合长期出行或备用使用。启用后可使用 90 日。</div>
<!-- 2. 套餐详情 -->
<div style="background: #34495e; color: #fff; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">✨ 套餐详情</div>
<div class="tm-card">&bull; 高速数据：100GB（5G/4G 网络）<br />&bull; 可用日数：90 日（启用日起至第 90 日香港时间 23:59）<br />&bull; 覆盖地区：中国内地及澳门<br />&bull; 话音/短信：配备香港号，仅可接收短信<br />&bull; SIM 类型：Nano、Micro、Normal 三合一设计，适合各款手机。</div>
<!-- 3. 增值规则 -->
<div style="background: #16a085; color: #fff; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">🔄 增值规则</div>
<div class="tm-card">&bull; 此 SIM 卡<strong>不可增值</strong><br />&bull; 当 90 日有效期到期或数据用完时，数据功能会被暂停<br />&bull; 未用完的流量作废，无法延长或叠加。</div>
<!-- 4. 使用说明 -->
<div style="background: #8e44ad; color: #fff; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">📱 使用说明</div>
<div class="tm-card">&bull; 启用后立即生效，有效期 90 日<br />&bull; 数据用完或到期后不可增值，需重新购买新卡。</div>
<!-- 5. 注意事项 -->
<div style="background: #2980b9; color: #fff; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">📎 注意事项</div>
<div class="tm-card">&bull; 上网请务必开启设备里的数据漫游开关<br />&bull; 超过有效期无法恢复<br />&bull; 免登记即插即用。</div>
<!-- 6. 免责声明 -->
<div style="background: #c0392b; color: #fff; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">⚠️ 免责声明</div>
<div class="tm-card">本文为整理版介绍，可能因时效性包含错误。实际套餐、资费与条款请以&nbsp;<strong>运营商官网公告</strong> 为准。</div>
</div>
              </div>',-1,0),
(5,2,'大中华15gb 无号码','有效期365天',110.00,1,5,'','/uploads/simcardhome/925c2559a6fa1dbcb13b5b004d974b8c.jpeg','<div class="row">
                <p><img style="display: block; margin-left: auto; margin-right: auto;" src="https://www.cuniq.com/pc-static/banner/pc/20240510_czk.jpg" alt="" width="1000" height="194" /></p>
<div style="border: 2px solid #666; border-radius: 16px; padding: 20px; background: none; max-width: 980px; margin: 0 auto;"><!-- 1. 产品介绍 -->
<div style="background: #2c3e50; color: #fff; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">📡 产品介绍 &mdash; 中国内地及澳门90日上网卡（100GB）</div>
<div class="tm-card"><strong>中国内地及澳门 90日上网卡</strong> 提供 5G/4G 流动数据服务，适合长期出行或备用使用。启用后可使用 90 日。</div>
<!-- 2. 套餐详情 -->
<div style="background: #34495e; color: #fff; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">✨ 套餐详情</div>
<div class="tm-card">&bull; 高速数据：100GB（5G/4G 网络）<br />&bull; 可用日数：90 日（启用日起至第 90 日香港时间 23:59）<br />&bull; 覆盖地区：中国内地及澳门<br />&bull; 话音/短信：配备香港号，仅可接收短信<br />&bull; SIM 类型：Nano、Micro、Normal 三合一设计，适合各款手机。</div>
<!-- 3. 增值规则 -->
<div style="background: #16a085; color: #fff; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">🔄 增值规则</div>
<div class="tm-card">&bull; 此 SIM 卡<strong>不可增值</strong><br />&bull; 当 90 日有效期到期或数据用完时，数据功能会被暂停<br />&bull; 未用完的流量作废，无法延长或叠加。</div>
<!-- 4. 使用说明 -->
<div style="background: #8e44ad; color: #fff; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">📱 使用说明</div>
<div class="tm-card">&bull; 启用后立即生效，有效期 90 日<br />&bull; 数据用完或到期后不可增值，需重新购买新卡。</div>
<!-- 5. 注意事项 -->
<div style="background: #2980b9; color: #fff; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">📎 注意事项</div>
<div class="tm-card">&bull; 上网请务必开启设备里的数据漫游开关<br />&bull; 超过有效期无法恢复<br />&bull; 免登记即插即用。</div>
<!-- 6. 免责声明 -->
<div style="background: #c0392b; color: #fff; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">⚠️ 免责声明</div>
<div class="tm-card">本文为整理版介绍，可能因时效性包含错误。实际套餐、资费与条款请以&nbsp;<strong>运营商官网公告</strong> 为准。</div>
</div>
              </div>',-1,0),
(6,2,'大中华 15+3gb 带号','有效期30天',126.00,1,6,'','/uploads/simcardhome/925c2559a6fa1dbcb13b5b004d974b8c.jpeg','<div class="row">
                <p><img style="display: block; margin-left: auto; margin-right: auto;" src="https://www.cuniq.com/pc-static/banner/pc/20240510_czk.jpg" alt="" width="1000" height="194" /></p>
<div style="border: 2px solid #666; border-radius: 16px; padding: 20px; background: none; max-width: 980px; margin: 0 auto;"><!-- 1. 产品介绍 -->
<div style="background: #2c3e50; color: #fff; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">📡 产品介绍 &mdash; 中国内地及澳门90日上网卡（100GB）</div>
<div class="tm-card"><strong>中国内地及澳门 90日上网卡</strong> 提供 5G/4G 流动数据服务，适合长期出行或备用使用。启用后可使用 90 日。</div>
<!-- 2. 套餐详情 -->
<div style="background: #34495e; color: #fff; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">✨ 套餐详情</div>
<div class="tm-card">&bull; 高速数据：100GB（5G/4G 网络）<br />&bull; 可用日数：90 日（启用日起至第 90 日香港时间 23:59）<br />&bull; 覆盖地区：中国内地及澳门<br />&bull; 话音/短信：配备香港号，仅可接收短信<br />&bull; SIM 类型：Nano、Micro、Normal 三合一设计，适合各款手机。</div>
<!-- 3. 增值规则 -->
<div style="background: #16a085; color: #fff; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">🔄 增值规则</div>
<div class="tm-card">&bull; 此 SIM 卡<strong>不可增值</strong><br />&bull; 当 90 日有效期到期或数据用完时，数据功能会被暂停<br />&bull; 未用完的流量作废，无法延长或叠加。</div>
<!-- 4. 使用说明 -->
<div style="background: #8e44ad; color: #fff; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">📱 使用说明</div>
<div class="tm-card">&bull; 启用后立即生效，有效期 90 日<br />&bull; 数据用完或到期后不可增值，需重新购买新卡。</div>
<!-- 5. 注意事项 -->
<div style="background: #2980b9; color: #fff; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">📎 注意事项</div>
<div class="tm-card">&bull; 上网请务必开启设备里的数据漫游开关<br />&bull; 超过有效期无法恢复<br />&bull; 免登记即插即用。</div>
<!-- 6. 免责声明 -->
<div style="background: #c0392b; color: #fff; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">⚠️ 免责声明</div>
<div class="tm-card">本文为整理版介绍，可能因时效性包含错误。实际套餐、资费与条款请以&nbsp;<strong>运营商官网公告</strong> 为准。</div>
</div>
              </div>',-1,0),
(7,2,'大中华 18+3gb 带号','有效期180天',165.00,1,7,'','/uploads/simcardhome/925c2559a6fa1dbcb13b5b004d974b8c.jpeg','<div class="row">
                <p><img style="display: block; margin-left: auto; margin-right: auto;" src="https://www.cuniq.com/pc-static/banner/pc/20240510_czk.jpg" alt="" width="1000" height="194" /></p>
<div style="border: 2px solid #666; border-radius: 16px; padding: 20px; background: none; max-width: 980px; margin: 0 auto;"><!-- 1. 产品介绍 -->
<div style="background: #2c3e50; color: #fff; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">📡 产品介绍 &mdash; 中国内地及澳门90日上网卡（100GB）</div>
<div class="tm-card"><strong>中国内地及澳门 90日上网卡</strong> 提供 5G/4G 流动数据服务，适合长期出行或备用使用。启用后可使用 90 日。</div>
<!-- 2. 套餐详情 -->
<div style="background: #34495e; color: #fff; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">✨ 套餐详情</div>
<div class="tm-card">&bull; 高速数据：100GB（5G/4G 网络）<br />&bull; 可用日数：90 日（启用日起至第 90 日香港时间 23:59）<br />&bull; 覆盖地区：中国内地及澳门<br />&bull; 话音/短信：配备香港号，仅可接收短信<br />&bull; SIM 类型：Nano、Micro、Normal 三合一设计，适合各款手机。</div>
<!-- 3. 增值规则 -->
<div style="background: #16a085; color: #fff; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">🔄 增值规则</div>
<div class="tm-card">&bull; 此 SIM 卡<strong>不可增值</strong><br />&bull; 当 90 日有效期到期或数据用完时，数据功能会被暂停<br />&bull; 未用完的流量作废，无法延长或叠加。</div>
<!-- 4. 使用说明 -->
<div style="background: #8e44ad; color: #fff; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">📱 使用说明</div>
<div class="tm-card">&bull; 启用后立即生效，有效期 90 日<br />&bull; 数据用完或到期后不可增值，需重新购买新卡。</div>
<!-- 5. 注意事项 -->
<div style="background: #2980b9; color: #fff; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">📎 注意事项</div>
<div class="tm-card">&bull; 上网请务必开启设备里的数据漫游开关<br />&bull; 超过有效期无法恢复<br />&bull; 免登记即插即用。</div>
<!-- 6. 免责声明 -->
<div style="background: #c0392b; color: #fff; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">⚠️ 免责声明</div>
<div class="tm-card">本文为整理版介绍，可能因时效性包含错误。实际套餐、资费与条款请以&nbsp;<strong>运营商官网公告</strong> 为准。</div>
</div>
              </div>',-1,0),
(8,2,'大中华 21+3gb 无号','有效期180天',138.00,1,8,'','/uploads/simcardhome/925c2559a6fa1dbcb13b5b004d974b8c.jpeg','<div class="row">
                <p><img style="display: block; margin-left: auto; margin-right: auto;" src="https://www.cuniq.com/pc-static/banner/pc/20240510_czk.jpg" alt="" width="1000" height="194" /></p>
<div style="border: 2px solid #666; border-radius: 16px; padding: 20px; background: none; max-width: 980px; margin: 0 auto;"><!-- 1. 产品介绍 -->
<div style="background: #2c3e50; color: #fff; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">📡 产品介绍 &mdash; 中国内地及澳门90日上网卡（100GB）</div>
<div class="tm-card"><strong>中国内地及澳门 90日上网卡</strong> 提供 5G/4G 流动数据服务，适合长期出行或备用使用。启用后可使用 90 日。</div>
<!-- 2. 套餐详情 -->
<div style="background: #34495e; color: #fff; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">✨ 套餐详情</div>
<div class="tm-card">&bull; 高速数据：100GB（5G/4G 网络）<br />&bull; 可用日数：90 日（启用日起至第 90 日香港时间 23:59）<br />&bull; 覆盖地区：中国内地及澳门<br />&bull; 话音/短信：配备香港号，仅可接收短信<br />&bull; SIM 类型：Nano、Micro、Normal 三合一设计，适合各款手机。</div>
<!-- 3. 增值规则 -->
<div style="background: #16a085; color: #fff; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">🔄 增值规则</div>
<div class="tm-card">&bull; 此 SIM 卡<strong>不可增值</strong><br />&bull; 当 90 日有效期到期或数据用完时，数据功能会被暂停<br />&bull; 未用完的流量作废，无法延长或叠加。</div>
<!-- 4. 使用说明 -->
<div style="background: #8e44ad; color: #fff; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">📱 使用说明</div>
<div class="tm-card">&bull; 启用后立即生效，有效期 90 日<br />&bull; 数据用完或到期后不可增值，需重新购买新卡。</div>
<!-- 5. 注意事项 -->
<div style="background: #2980b9; color: #fff; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">📎 注意事项</div>
<div class="tm-card">&bull; 上网请务必开启设备里的数据漫游开关<br />&bull; 超过有效期无法恢复<br />&bull; 免登记即插即用。</div>
<!-- 6. 免责声明 -->
<div style="background: #c0392b; color: #fff; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">⚠️ 免责声明</div>
<div class="tm-card">本文为整理版介绍，可能因时效性包含错误。实际套餐、资费与条款请以&nbsp;<strong>运营商官网公告</strong> 为准。</div>
</div>
              </div>',-1,0),
(9,2,'大中华 25+5gb 无号','有效期365天',162.00,1,9,'','/uploads/simcardhome/925c2559a6fa1dbcb13b5b004d974b8c.jpeg','<div class="row">
                <p><img style="display: block; margin-left: auto; margin-right: auto;" src="https://www.cuniq.com/pc-static/banner/pc/20240510_czk.jpg" alt="" width="1000" height="194" /></p>
<div style="border: 2px solid #666; border-radius: 16px; padding: 20px; background: none; max-width: 980px; margin: 0 auto;"><!-- 1. 产品介绍 -->
<div style="background: #2c3e50; color: #fff; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">📡 产品介绍 &mdash; 中国内地及澳门90日上网卡（100GB）</div>
<div class="tm-card"><strong>中国内地及澳门 90日上网卡</strong> 提供 5G/4G 流动数据服务，适合长期出行或备用使用。启用后可使用 90 日。</div>
<!-- 2. 套餐详情 -->
<div style="background: #34495e; color: #fff; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">✨ 套餐详情</div>
<div class="tm-card">&bull; 高速数据：100GB（5G/4G 网络）<br />&bull; 可用日数：90 日（启用日起至第 90 日香港时间 23:59）<br />&bull; 覆盖地区：中国内地及澳门<br />&bull; 话音/短信：配备香港号，仅可接收短信<br />&bull; SIM 类型：Nano、Micro、Normal 三合一设计，适合各款手机。</div>
<!-- 3. 增值规则 -->
<div style="background: #16a085; color: #fff; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">🔄 增值规则</div>
<div class="tm-card">&bull; 此 SIM 卡<strong>不可增值</strong><br />&bull; 当 90 日有效期到期或数据用完时，数据功能会被暂停<br />&bull; 未用完的流量作废，无法延长或叠加。</div>
<!-- 4. 使用说明 -->
<div style="background: #8e44ad; color: #fff; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">📱 使用说明</div>
<div class="tm-card">&bull; 启用后立即生效，有效期 90 日<br />&bull; 数据用完或到期后不可增值，需重新购买新卡。</div>
<!-- 5. 注意事项 -->
<div style="background: #2980b9; color: #fff; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">📎 注意事项</div>
<div class="tm-card">&bull; 上网请务必开启设备里的数据漫游开关<br />&bull; 超过有效期无法恢复<br />&bull; 免登记即插即用。</div>
<!-- 6. 免责声明 -->
<div style="background: #c0392b; color: #fff; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">⚠️ 免责声明</div>
<div class="tm-card">本文为整理版介绍，可能因时效性包含错误。实际套餐、资费与条款请以&nbsp;<strong>运营商官网公告</strong> 为准。</div>
</div>
              </div>',-1,0),
(10,2,'大中华 25+5gb 带号','有效期365天',182.00,1,10,'','/uploads/simcardhome/925c2559a6fa1dbcb13b5b004d974b8c.jpeg','<div class="row">
                <p><img style="display: block; margin-left: auto; margin-right: auto;" src="https://www.cuniq.com/pc-static/banner/pc/20240510_czk.jpg" alt="" width="1000" height="194" /></p>
<div style="border: 2px solid #666; border-radius: 16px; padding: 20px; background: none; max-width: 980px; margin: 0 auto;"><!-- 1. 产品介绍 -->
<div style="background: #2c3e50; color: #fff; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">📡 产品介绍 &mdash; 中国内地及澳门90日上网卡（100GB）</div>
<div class="tm-card"><strong>中国内地及澳门 90日上网卡</strong> 提供 5G/4G 流动数据服务，适合长期出行或备用使用。启用后可使用 90 日。</div>
<!-- 2. 套餐详情 -->
<div style="background: #34495e; color: #fff; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">✨ 套餐详情</div>
<div class="tm-card">&bull; 高速数据：100GB（5G/4G 网络）<br />&bull; 可用日数：90 日（启用日起至第 90 日香港时间 23:59）<br />&bull; 覆盖地区：中国内地及澳门<br />&bull; 话音/短信：配备香港号，仅可接收短信<br />&bull; SIM 类型：Nano、Micro、Normal 三合一设计，适合各款手机。</div>
<!-- 3. 增值规则 -->
<div style="background: #16a085; color: #fff; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">🔄 增值规则</div>
<div class="tm-card">&bull; 此 SIM 卡<strong>不可增值</strong><br />&bull; 当 90 日有效期到期或数据用完时，数据功能会被暂停<br />&bull; 未用完的流量作废，无法延长或叠加。</div>
<!-- 4. 使用说明 -->
<div style="background: #8e44ad; color: #fff; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">📱 使用说明</div>
<div class="tm-card">&bull; 启用后立即生效，有效期 90 日<br />&bull; 数据用完或到期后不可增值，需重新购买新卡。</div>
<!-- 5. 注意事项 -->
<div style="background: #2980b9; color: #fff; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">📎 注意事项</div>
<div class="tm-card">&bull; 上网请务必开启设备里的数据漫游开关<br />&bull; 超过有效期无法恢复<br />&bull; 免登记即插即用。</div>
<!-- 6. 免责声明 -->
<div style="background: #c0392b; color: #fff; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">⚠️ 免责声明</div>
<div class="tm-card">本文为整理版介绍，可能因时效性包含错误。实际套餐、资费与条款请以&nbsp;<strong>运营商官网公告</strong> 为准。</div>
</div>
              </div>',-1,0),
(11,2,'大中华 38gb 带号','有效期180天',215.00,1,11,'','/uploads/simcardhome/925c2559a6fa1dbcb13b5b004d974b8c.jpeg','<div class="row">
                <p><img style="display: block; margin-left: auto; margin-right: auto;" src="https://www.cuniq.com/pc-static/banner/pc/20240510_czk.jpg" alt="" width="1000" height="194" /></p>
<div style="border: 2px solid #666; border-radius: 16px; padding: 20px; background: none; max-width: 980px; margin: 0 auto;"><!-- 1. 产品介绍 -->
<div style="background: #2c3e50; color: #fff; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">📡 产品介绍 &mdash; 中国内地及澳门90日上网卡（100GB）</div>
<div class="tm-card"><strong>中国内地及澳门 90日上网卡</strong> 提供 5G/4G 流动数据服务，适合长期出行或备用使用。启用后可使用 90 日。</div>
<!-- 2. 套餐详情 -->
<div style="background: #34495e; color: #fff; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">✨ 套餐详情</div>
<div class="tm-card">&bull; 高速数据：100GB（5G/4G 网络）<br />&bull; 可用日数：90 日（启用日起至第 90 日香港时间 23:59）<br />&bull; 覆盖地区：中国内地及澳门<br />&bull; 话音/短信：配备香港号，仅可接收短信<br />&bull; SIM 类型：Nano、Micro、Normal 三合一设计，适合各款手机。</div>
<!-- 3. 增值规则 -->
<div style="background: #16a085; color: #fff; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">🔄 增值规则</div>
<div class="tm-card">&bull; 此 SIM 卡<strong>不可增值</strong><br />&bull; 当 90 日有效期到期或数据用完时，数据功能会被暂停<br />&bull; 未用完的流量作废，无法延长或叠加。</div>
<!-- 4. 使用说明 -->
<div style="background: #8e44ad; color: #fff; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">📱 使用说明</div>
<div class="tm-card">&bull; 启用后立即生效，有效期 90 日<br />&bull; 数据用完或到期后不可增值，需重新购买新卡。</div>
<!-- 5. 注意事项 -->
<div style="background: #2980b9; color: #fff; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">📎 注意事项</div>
<div class="tm-card">&bull; 上网请务必开启设备里的数据漫游开关<br />&bull; 超过有效期无法恢复<br />&bull; 免登记即插即用。</div>
<!-- 6. 免责声明 -->
<div style="background: #c0392b; color: #fff; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">⚠️ 免责声明</div>
<div class="tm-card">本文为整理版介绍，可能因时效性包含错误。实际套餐、资费与条款请以&nbsp;<strong>运营商官网公告</strong> 为准。</div>
</div>
              </div>',-1,0),
(12,2,'大中华68gb 带号','有效期180天',335.00,1,12,'','/uploads/simcardhome/925c2559a6fa1dbcb13b5b004d974b8c.jpeg','<div class="row">
                <p><img style="display: block; margin-left: auto; margin-right: auto;" src="https://www.cuniq.com/pc-static/banner/pc/20240510_czk.jpg" alt="" width="1000" height="194" /></p>
<div style="border: 2px solid #666; border-radius: 16px; padding: 20px; background: none; max-width: 980px; margin: 0 auto;"><!-- 1. 产品介绍 -->
<div style="background: #2c3e50; color: #fff; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">📡 产品介绍 &mdash; 中国内地及澳门90日上网卡（100GB）</div>
<div class="tm-card"><strong>中国内地及澳门 90日上网卡</strong> 提供 5G/4G 流动数据服务，适合长期出行或备用使用。启用后可使用 90 日。</div>
<!-- 2. 套餐详情 -->
<div style="background: #34495e; color: #fff; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">✨ 套餐详情</div>
<div class="tm-card">&bull; 高速数据：100GB（5G/4G 网络）<br />&bull; 可用日数：90 日（启用日起至第 90 日香港时间 23:59）<br />&bull; 覆盖地区：中国内地及澳门<br />&bull; 话音/短信：配备香港号，仅可接收短信<br />&bull; SIM 类型：Nano、Micro、Normal 三合一设计，适合各款手机。</div>
<!-- 3. 增值规则 -->
<div style="background: #16a085; color: #fff; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">🔄 增值规则</div>
<div class="tm-card">&bull; 此 SIM 卡<strong>不可增值</strong><br />&bull; 当 90 日有效期到期或数据用完时，数据功能会被暂停<br />&bull; 未用完的流量作废，无法延长或叠加。</div>
<!-- 4. 使用说明 -->
<div style="background: #8e44ad; color: #fff; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">📱 使用说明</div>
<div class="tm-card">&bull; 启用后立即生效，有效期 90 日<br />&bull; 数据用完或到期后不可增值，需重新购买新卡。</div>
<!-- 5. 注意事项 -->
<div style="background: #2980b9; color: #fff; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">📎 注意事项</div>
<div class="tm-card">&bull; 上网请务必开启设备里的数据漫游开关<br />&bull; 超过有效期无法恢复<br />&bull; 免登记即插即用。</div>
<!-- 6. 免责声明 -->
<div style="background: #c0392b; color: #fff; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">⚠️ 免责声明</div>
<div class="tm-card">本文为整理版介绍，可能因时效性包含错误。实际套餐、资费与条款请以&nbsp;<strong>运营商官网公告</strong> 为准。</div>
</div>
              </div>',-1,0),
(13,2,'大中华 100gb 带号','有效期90天',450.00,1,13,'','/uploads/simcardhome/925c2559a6fa1dbcb13b5b004d974b8c.jpeg','<div class="row">
                <p><img style="display: block; margin-left: auto; margin-right: auto;" src="https://www.cuniq.com/pc-static/banner/pc/20240510_czk.jpg" alt="" width="1000" height="194" /></p>
<div style="border: 2px solid #666; border-radius: 16px; padding: 20px; background: none; max-width: 980px; margin: 0 auto;"><!-- 1. 产品介绍 -->
<div style="background: #2c3e50; color: #fff; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">📡 产品介绍 &mdash; 中国内地及澳门90日上网卡（100GB）</div>
<div class="tm-card"><strong>中国内地及澳门 90日上网卡</strong> 提供 5G/4G 流动数据服务，适合长期出行或备用使用。启用后可使用 90 日。</div>
<!-- 2. 套餐详情 -->
<div style="background: #34495e; color: #fff; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">✨ 套餐详情</div>
<div class="tm-card">&bull; 高速数据：100GB（5G/4G 网络）<br />&bull; 可用日数：90 日（启用日起至第 90 日香港时间 23:59）<br />&bull; 覆盖地区：中国内地及澳门<br />&bull; 话音/短信：配备香港号，仅可接收短信<br />&bull; SIM 类型：Nano、Micro、Normal 三合一设计，适合各款手机。</div>
<!-- 3. 增值规则 -->
<div style="background: #16a085; color: #fff; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">🔄 增值规则</div>
<div class="tm-card">&bull; 此 SIM 卡<strong>不可增值</strong><br />&bull; 当 90 日有效期到期或数据用完时，数据功能会被暂停<br />&bull; 未用完的流量作废，无法延长或叠加。</div>
<!-- 4. 使用说明 -->
<div style="background: #8e44ad; color: #fff; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">📱 使用说明</div>
<div class="tm-card">&bull; 启用后立即生效，有效期 90 日<br />&bull; 数据用完或到期后不可增值，需重新购买新卡。</div>
<!-- 5. 注意事项 -->
<div style="background: #2980b9; color: #fff; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">📎 注意事项</div>
<div class="tm-card">&bull; 上网请务必开启设备里的数据漫游开关<br />&bull; 超过有效期无法恢复<br />&bull; 免登记即插即用。</div>
<!-- 6. 免责声明 -->
<div style="background: #c0392b; color: #fff; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">⚠️ 免责声明</div>
<div class="tm-card">本文为整理版介绍，可能因时效性包含错误。实际套餐、资费与条款请以&nbsp;<strong>运营商官网公告</strong> 为准。</div>
</div>
              </div>',-1,0),
(14,12,'Mass10gb带号','有效期1年（365天）',110.00,1,14,'','/uploads/simcardhome/a83645bdb29b67938d7c6c610b27f592.jpeg','<div class="row">
                <div style="border: 2px solid #666; border-radius: 16px; padding: 20px; font-family: \'Microsoft YaHei\',sans-serif; background: none;"><!-- 运营商介绍 -->
<div style="background: #2c3e50; color: #fff; text-shadow: 1px 1px 2px #000; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">📡 运营商介绍</div>
<div class="cuc-text">香港大众电讯推出的「一年 10GB 数据卡」，附送香港号码，支持中国内地与澳门漫游。在中国内地使用时接入中国联通网络，信号稳定，适合跨境用户。</div>
<!-- 产品亮点 -->
<div style="background: #34495e; color: #fff; text-shadow: 1px 1px 2px #000; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">✨ 产品亮点</div>
<div class="cuc-text">• 一年有效期（365 日）<br />• 总流量 10GB，两地共用<br />• 附送香港号码，可收验证码<br />• 在中国内地使用联通信号<br />• 无合约、无月租，费用透明</div>
<!-- 卡内包含 -->
<div style="background: #7f8c8d; color: #fff; text-shadow: 1px 1px 2px #000; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">💳 卡内包含</div>
<div class="cuc-text">• 面值：HK$148<br />• 有效期：365 天（启用日起计）<br />• 初始数据：10GB（内地/澳门共用）<br />• 附送香港号码，支持短信接收</div>
<!-- 保号方法 -->
<div style="background: #16a085; color: #fff; text-shadow: 1px 1px 2px #000; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">🔒 在中国最低成本保号</div>
<div class="cuc-text">• 每年购买一次即可延长号码有效期<br />• 在中国内地可免费接收短信，适合长期保号<br />• 无需额外月租，按套餐有效期使用</div>
<!-- 中国·香港·澳门资费 -->
<div style="background: #8e44ad; color: #fff; text-shadow: 1px 1px 2px #000; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">🌏 中国·香港·澳门资费</div>
<div class="cuc-text">📶 数据：<br />• 套餐内含 10GB  高速流量<br />• 两地共用（中国/澳门）<br /><br />✉️ 短信：<br />• 接收短信：免费（中国/澳门均可）<br /><br />📞 通话：<br />• 本卡主要为数据卡，不含语音分钟<br />• 可接收来电短信通知（需绑定应用）</div>
<!-- 实名登记 -->
<div style="background: #d35400; color: #fff; text-shadow: 1px 1px 2px #000; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">📝 实名登记</div>
<div class="cuc-text">暂无需登记，如有变更以实际为准。</div>
<!-- 充值与自助 -->
<div style="background: #2980b9; color: #fff; text-shadow: 1px 1px 2px #000; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">💰 充值与自助服务</div>
<div class="cuc-text">• 可通过大众电讯官网或合作渠道充值<br />• 支持电子钱包充值<br />• 查询指令：USSD 或官网账户查询余额与剩余流量 *#149*888#</div>
<!-- 免责声明 -->
<div style="background: #c0392b; color: #fff; text-shadow: 1px 1px 2px #000; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">⚠️ 免责声明与转载说明</div>
<div class="cuc-text">本介绍仅供参考，具体资费与条款以香港大众电讯官方公告为准。所有数据优惠均以卡片有效期内使用为限。</div>
</div>
              </div>',-1,0),
(15,12,'Mass20gb带号','有效期1年（365天）',140.00,1,15,'','/uploads/simcardhome/a83645bdb29b67938d7c6c610b27f592.jpeg','<div class="row">
                <div style="border: 2px solid #666; border-radius: 16px; padding: 20px; font-family: \'Microsoft YaHei\',sans-serif; background: none;"><!-- 运营商介绍 -->
<div style="background: #2c3e50; color: #fff; text-shadow: 1px 1px 2px #000; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">📡 运营商介绍</div>
<div class="cuc-text">香港大众电讯推出的「一年 10GB 数据卡」，附送香港号码，支持中国内地与澳门漫游。在中国内地使用时接入中国联通网络，信号稳定，适合跨境用户。</div>
<!-- 产品亮点 -->
<div style="background: #34495e; color: #fff; text-shadow: 1px 1px 2px #000; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">✨ 产品亮点</div>
<div class="cuc-text">• 一年有效期（365 日）<br />• 总流量 10GB，两地共用<br />• 附送香港号码，可收验证码<br />• 在中国内地使用联通信号<br />• 无合约、无月租，费用透明</div>
<!-- 卡内包含 -->
<div style="background: #7f8c8d; color: #fff; text-shadow: 1px 1px 2px #000; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">💳 卡内包含</div>
<div class="cuc-text">• 面值：HK$148<br />• 有效期：365 天（启用日起计）<br />• 初始数据：10GB（内地/澳门共用）<br />• 附送香港号码，支持短信接收</div>
<!-- 保号方法 -->
<div style="background: #16a085; color: #fff; text-shadow: 1px 1px 2px #000; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">🔒 在中国最低成本保号</div>
<div class="cuc-text">• 每年购买一次即可延长号码有效期<br />• 在中国内地可免费接收短信，适合长期保号<br />• 无需额外月租，按套餐有效期使用</div>
<!-- 中国·香港·澳门资费 -->
<div style="background: #8e44ad; color: #fff; text-shadow: 1px 1px 2px #000; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">🌏 中国·香港·澳门资费</div>
<div class="cuc-text">📶 数据：<br />• 套餐内含 10GB  高速流量<br />• 两地共用（中国/澳门）<br /><br />✉️ 短信：<br />• 接收短信：免费（中国/澳门均可）<br /><br />📞 通话：<br />• 本卡主要为数据卡，不含语音分钟<br />• 可接收来电短信通知（需绑定应用）</div>
<!-- 实名登记 -->
<div style="background: #d35400; color: #fff; text-shadow: 1px 1px 2px #000; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">📝 实名登记</div>
<div class="cuc-text">暂无需登记，如有变更以实际为准。</div>
<!-- 充值与自助 -->
<div style="background: #2980b9; color: #fff; text-shadow: 1px 1px 2px #000; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">💰 充值与自助服务</div>
<div class="cuc-text">• 可通过大众电讯官网或合作渠道充值<br />• 支持电子钱包充值<br />• 查询指令：USSD 或官网账户查询余额与剩余流量 *#149*888#</div>
<!-- 免责声明 -->
<div style="background: #c0392b; color: #fff; text-shadow: 1px 1px 2px #000; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">⚠️ 免责声明与转载说明</div>
<div class="cuc-text">本介绍仅供参考，具体资费与条款以香港大众电讯官方公告为准。所有数据优惠均以卡片有效期内使用为限。</div>
</div>
              </div>',-1,0),
(16,12,'Mass21gb带号','有效期1年（365天）',150.00,1,16,'首21g高速流量后限速不限量','/uploads/simcardhome/a83645bdb29b67938d7c6c610b27f592.jpeg','<div class="row">
                <div style="border: 2px solid #666; border-radius: 16px; padding: 20px; font-family: \'Microsoft YaHei\',sans-serif; background: none;"><!-- 运营商介绍 -->
<div style="background: #2c3e50; color: #fff; text-shadow: 1px 1px 2px #000; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">📡 运营商介绍</div>
<div class="cuc-text">香港大众电讯推出的「一年 10GB 数据卡」，附送香港号码，支持中国内地与澳门漫游。在中国内地使用时接入中国联通网络，信号稳定，适合跨境用户。</div>
<!-- 产品亮点 -->
<div style="background: #34495e; color: #fff; text-shadow: 1px 1px 2px #000; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">✨ 产品亮点</div>
<div class="cuc-text">• 一年有效期（365 日）<br />• 总流量 10GB，两地共用<br />• 附送香港号码，可收验证码<br />• 在中国内地使用联通信号<br />• 无合约、无月租，费用透明</div>
<!-- 卡内包含 -->
<div style="background: #7f8c8d; color: #fff; text-shadow: 1px 1px 2px #000; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">💳 卡内包含</div>
<div class="cuc-text">• 面值：HK$148<br />• 有效期：365 天（启用日起计）<br />• 初始数据：10GB（内地/澳门共用）<br />• 附送香港号码，支持短信接收</div>
<!-- 保号方法 -->
<div style="background: #16a085; color: #fff; text-shadow: 1px 1px 2px #000; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">🔒 在中国最低成本保号</div>
<div class="cuc-text">• 每年购买一次即可延长号码有效期<br />• 在中国内地可免费接收短信，适合长期保号<br />• 无需额外月租，按套餐有效期使用</div>
<!-- 中国·香港·澳门资费 -->
<div style="background: #8e44ad; color: #fff; text-shadow: 1px 1px 2px #000; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">🌏 中国·香港·澳门资费</div>
<div class="cuc-text">📶 数据：<br />• 套餐内含 10GB  高速流量<br />• 两地共用（中国/澳门）<br /><br />✉️ 短信：<br />• 接收短信：免费（中国/澳门均可）<br /><br />📞 通话：<br />• 本卡主要为数据卡，不含语音分钟<br />• 可接收来电短信通知（需绑定应用）</div>
<!-- 实名登记 -->
<div style="background: #d35400; color: #fff; text-shadow: 1px 1px 2px #000; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">📝 实名登记</div>
<div class="cuc-text">暂无需登记，如有变更以实际为准。</div>
<!-- 充值与自助 -->
<div style="background: #2980b9; color: #fff; text-shadow: 1px 1px 2px #000; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">💰 充值与自助服务</div>
<div class="cuc-text">• 可通过大众电讯官网或合作渠道充值<br />• 支持电子钱包充值<br />• 查询指令：USSD 或官网账户查询余额与剩余流量 *#149*888#</div>
<!-- 免责声明 -->
<div style="background: #c0392b; color: #fff; text-shadow: 1px 1px 2px #000; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">⚠️ 免责声明与转载说明</div>
<div class="cuc-text">本介绍仅供参考，具体资费与条款以香港大众电讯官方公告为准。所有数据优惠均以卡片有效期内使用为限。</div>
</div>
              </div>',-1,0),
(17,12,'Mass30gb带号','有效期1年（365天）',185.00,1,17,'','/uploads/simcardhome/a83645bdb29b67938d7c6c610b27f592.jpeg','<div class="row">
                <div style="border: 2px solid #666; border-radius: 16px; padding: 20px; font-family: \'Microsoft YaHei\',sans-serif; background: none;"><!-- 运营商介绍 -->
<div style="background: #2c3e50; color: #fff; text-shadow: 1px 1px 2px #000; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">📡 运营商介绍</div>
<div class="cuc-text">香港大众电讯推出的「一年 10GB 数据卡」，附送香港号码，支持中国内地与澳门漫游。在中国内地使用时接入中国联通网络，信号稳定，适合跨境用户。</div>
<!-- 产品亮点 -->
<div style="background: #34495e; color: #fff; text-shadow: 1px 1px 2px #000; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">✨ 产品亮点</div>
<div class="cuc-text">• 一年有效期（365 日）<br />• 总流量 10GB，两地共用<br />• 附送香港号码，可收验证码<br />• 在中国内地使用联通信号<br />• 无合约、无月租，费用透明</div>
<!-- 卡内包含 -->
<div style="background: #7f8c8d; color: #fff; text-shadow: 1px 1px 2px #000; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">💳 卡内包含</div>
<div class="cuc-text">• 面值：HK$148<br />• 有效期：365 天（启用日起计）<br />• 初始数据：10GB（内地/澳门共用）<br />• 附送香港号码，支持短信接收</div>
<!-- 保号方法 -->
<div style="background: #16a085; color: #fff; text-shadow: 1px 1px 2px #000; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">🔒 在中国最低成本保号</div>
<div class="cuc-text">• 每年购买一次即可延长号码有效期<br />• 在中国内地可免费接收短信，适合长期保号<br />• 无需额外月租，按套餐有效期使用</div>
<!-- 中国·香港·澳门资费 -->
<div style="background: #8e44ad; color: #fff; text-shadow: 1px 1px 2px #000; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">🌏 中国·香港·澳门资费</div>
<div class="cuc-text">📶 数据：<br />• 套餐内含 10GB  高速流量<br />• 两地共用（中国/澳门）<br /><br />✉️ 短信：<br />• 接收短信：免费（中国/澳门均可）<br /><br />📞 通话：<br />• 本卡主要为数据卡，不含语音分钟<br />• 可接收来电短信通知（需绑定应用）</div>
<!-- 实名登记 -->
<div style="background: #d35400; color: #fff; text-shadow: 1px 1px 2px #000; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">📝 实名登记</div>
<div class="cuc-text">暂无需登记，如有变更以实际为准。</div>
<!-- 充值与自助 -->
<div style="background: #2980b9; color: #fff; text-shadow: 1px 1px 2px #000; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">💰 充值与自助服务</div>
<div class="cuc-text">• 可通过大众电讯官网或合作渠道充值<br />• 支持电子钱包充值<br />• 查询指令：USSD 或官网账户查询余额与剩余流量 *#149*888#</div>
<!-- 免责声明 -->
<div style="background: #c0392b; color: #fff; text-shadow: 1px 1px 2px #000; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">⚠️ 免责声明与转载说明</div>
<div class="cuc-text">本介绍仅供参考，具体资费与条款以香港大众电讯官方公告为准。所有数据优惠均以卡片有效期内使用为限。</div>
</div>
              </div>',-1,0),
(18,12,'Mass40gb带号','有效期1年（365天）',215.00,1,18,'','/uploads/simcardhome/a83645bdb29b67938d7c6c610b27f592.jpeg','<div class="row">
                <div style="border: 2px solid #666; border-radius: 16px; padding: 20px; font-family: \'Microsoft YaHei\',sans-serif; background: none;"><!-- 运营商介绍 -->
<div style="background: #2c3e50; color: #fff; text-shadow: 1px 1px 2px #000; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">📡 运营商介绍</div>
<div class="cuc-text">香港大众电讯推出的「一年 10GB 数据卡」，附送香港号码，支持中国内地与澳门漫游。在中国内地使用时接入中国联通网络，信号稳定，适合跨境用户。</div>
<!-- 产品亮点 -->
<div style="background: #34495e; color: #fff; text-shadow: 1px 1px 2px #000; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">✨ 产品亮点</div>
<div class="cuc-text">• 一年有效期（365 日）<br />• 总流量 10GB，两地共用<br />• 附送香港号码，可收验证码<br />• 在中国内地使用联通信号<br />• 无合约、无月租，费用透明</div>
<!-- 卡内包含 -->
<div style="background: #7f8c8d; color: #fff; text-shadow: 1px 1px 2px #000; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">💳 卡内包含</div>
<div class="cuc-text">• 面值：HK$148<br />• 有效期：365 天（启用日起计）<br />• 初始数据：10GB（内地/澳门共用）<br />• 附送香港号码，支持短信接收</div>
<!-- 保号方法 -->
<div style="background: #16a085; color: #fff; text-shadow: 1px 1px 2px #000; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">🔒 在中国最低成本保号</div>
<div class="cuc-text">• 每年购买一次即可延长号码有效期<br />• 在中国内地可免费接收短信，适合长期保号<br />• 无需额外月租，按套餐有效期使用</div>
<!-- 中国·香港·澳门资费 -->
<div style="background: #8e44ad; color: #fff; text-shadow: 1px 1px 2px #000; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">🌏 中国·香港·澳门资费</div>
<div class="cuc-text">📶 数据：<br />• 套餐内含 10GB  高速流量<br />• 两地共用（中国/澳门）<br /><br />✉️ 短信：<br />• 接收短信：免费（中国/澳门均可）<br /><br />📞 通话：<br />• 本卡主要为数据卡，不含语音分钟<br />• 可接收来电短信通知（需绑定应用）</div>
<!-- 实名登记 -->
<div style="background: #d35400; color: #fff; text-shadow: 1px 1px 2px #000; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">📝 实名登记</div>
<div class="cuc-text">暂无需登记，如有变更以实际为准。</div>
<!-- 充值与自助 -->
<div style="background: #2980b9; color: #fff; text-shadow: 1px 1px 2px #000; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">💰 充值与自助服务</div>
<div class="cuc-text">• 可通过大众电讯官网或合作渠道充值<br />• 支持电子钱包充值<br />• 查询指令：USSD 或官网账户查询余额与剩余流量 *#149*888#</div>
<!-- 免责声明 -->
<div style="background: #c0392b; color: #fff; text-shadow: 1px 1px 2px #000; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">⚠️ 免责声明与转载说明</div>
<div class="cuc-text">本介绍仅供参考，具体资费与条款以香港大众电讯官方公告为准。所有数据优惠均以卡片有效期内使用为限。</div>
</div>
              </div>',-1,0),
(19,12,'Mass60gb带号','有效期1年（365天）',305.00,1,19,'','/uploads/simcardhome/a83645bdb29b67938d7c6c610b27f592.jpeg','<div class="row">
                <div style="border: 2px solid #666; border-radius: 16px; padding: 20px; font-family: \'Microsoft YaHei\',sans-serif; background: none;"><!-- 运营商介绍 -->
<div style="background: #2c3e50; color: #fff; text-shadow: 1px 1px 2px #000; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">📡 运营商介绍</div>
<div class="cuc-text">香港大众电讯推出的「一年 10GB 数据卡」，附送香港号码，支持中国内地与澳门漫游。在中国内地使用时接入中国联通网络，信号稳定，适合跨境用户。</div>
<!-- 产品亮点 -->
<div style="background: #34495e; color: #fff; text-shadow: 1px 1px 2px #000; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">✨ 产品亮点</div>
<div class="cuc-text">• 一年有效期（365 日）<br />• 总流量 10GB，两地共用<br />• 附送香港号码，可收验证码<br />• 在中国内地使用联通信号<br />• 无合约、无月租，费用透明</div>
<!-- 卡内包含 -->
<div style="background: #7f8c8d; color: #fff; text-shadow: 1px 1px 2px #000; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">💳 卡内包含</div>
<div class="cuc-text">• 面值：HK$148<br />• 有效期：365 天（启用日起计）<br />• 初始数据：10GB（内地/澳门共用）<br />• 附送香港号码，支持短信接收</div>
<!-- 保号方法 -->
<div style="background: #16a085; color: #fff; text-shadow: 1px 1px 2px #000; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">🔒 在中国最低成本保号</div>
<div class="cuc-text">• 每年购买一次即可延长号码有效期<br />• 在中国内地可免费接收短信，适合长期保号<br />• 无需额外月租，按套餐有效期使用</div>
<!-- 中国·香港·澳门资费 -->
<div style="background: #8e44ad; color: #fff; text-shadow: 1px 1px 2px #000; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">🌏 中国·香港·澳门资费</div>
<div class="cuc-text">📶 数据：<br />• 套餐内含 10GB  高速流量<br />• 两地共用（中国/澳门）<br /><br />✉️ 短信：<br />• 接收短信：免费（中国/澳门均可）<br /><br />📞 通话：<br />• 本卡主要为数据卡，不含语音分钟<br />• 可接收来电短信通知（需绑定应用）</div>
<!-- 实名登记 -->
<div style="background: #d35400; color: #fff; text-shadow: 1px 1px 2px #000; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">📝 实名登记</div>
<div class="cuc-text">暂无需登记，如有变更以实际为准。</div>
<!-- 充值与自助 -->
<div style="background: #2980b9; color: #fff; text-shadow: 1px 1px 2px #000; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">💰 充值与自助服务</div>
<div class="cuc-text">• 可通过大众电讯官网或合作渠道充值<br />• 支持电子钱包充值<br />• 查询指令：USSD 或官网账户查询余额与剩余流量 *#149*888#</div>
<!-- 免责声明 -->
<div style="background: #c0392b; color: #fff; text-shadow: 1px 1px 2px #000; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">⚠️ 免责声明与转载说明</div>
<div class="cuc-text">本介绍仅供参考，具体资费与条款以香港大众电讯官方公告为准。所有数据优惠均以卡片有效期内使用为限。</div>
</div>
              </div>',-1,0),
(20,12,'Mass100gb带号','有效期2年（730天）',510.00,1,20,'','/uploads/simcardhome/a83645bdb29b67938d7c6c610b27f592.jpeg','<div class="row">
                <div style="border: 2px solid #666; border-radius: 16px; padding: 20px; font-family: \'Microsoft YaHei\',sans-serif; background: none;"><!-- 运营商介绍 -->
<div style="background: #2c3e50; color: #fff; text-shadow: 1px 1px 2px #000; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">📡 运营商介绍</div>
<div class="cuc-text">香港大众电讯推出的「一年 10GB 数据卡」，附送香港号码，支持中国内地与澳门漫游。在中国内地使用时接入中国联通网络，信号稳定，适合跨境用户。</div>
<!-- 产品亮点 -->
<div style="background: #34495e; color: #fff; text-shadow: 1px 1px 2px #000; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">✨ 产品亮点</div>
<div class="cuc-text">• 一年有效期（365 日）<br />• 总流量 10GB，两地共用<br />• 附送香港号码，可收验证码<br />• 在中国内地使用联通信号<br />• 无合约、无月租，费用透明</div>
<!-- 卡内包含 -->
<div style="background: #7f8c8d; color: #fff; text-shadow: 1px 1px 2px #000; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">💳 卡内包含</div>
<div class="cuc-text">• 面值：HK$148<br />• 有效期：365 天（启用日起计）<br />• 初始数据：10GB（内地/澳门共用）<br />• 附送香港号码，支持短信接收</div>
<!-- 保号方法 -->
<div style="background: #16a085; color: #fff; text-shadow: 1px 1px 2px #000; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">🔒 在中国最低成本保号</div>
<div class="cuc-text">• 每年购买一次即可延长号码有效期<br />• 在中国内地可免费接收短信，适合长期保号<br />• 无需额外月租，按套餐有效期使用</div>
<!-- 中国·香港·澳门资费 -->
<div style="background: #8e44ad; color: #fff; text-shadow: 1px 1px 2px #000; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">🌏 中国·香港·澳门资费</div>
<div class="cuc-text">📶 数据：<br />• 套餐内含 10GB  高速流量<br />• 两地共用（中国/澳门）<br /><br />✉️ 短信：<br />• 接收短信：免费（中国/澳门均可）<br /><br />📞 通话：<br />• 本卡主要为数据卡，不含语音分钟<br />• 可接收来电短信通知（需绑定应用）</div>
<!-- 实名登记 -->
<div style="background: #d35400; color: #fff; text-shadow: 1px 1px 2px #000; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">📝 实名登记</div>
<div class="cuc-text">暂无需登记，如有变更以实际为准。</div>
<!-- 充值与自助 -->
<div style="background: #2980b9; color: #fff; text-shadow: 1px 1px 2px #000; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">💰 充值与自助服务</div>
<div class="cuc-text">• 可通过大众电讯官网或合作渠道充值<br />• 支持电子钱包充值<br />• 查询指令：USSD 或官网账户查询余额与剩余流量 *#149*888#</div>
<!-- 免责声明 -->
<div style="background: #c0392b; color: #fff; text-shadow: 1px 1px 2px #000; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">⚠️ 免责声明与转载说明</div>
<div class="cuc-text">本介绍仅供参考，具体资费与条款以香港大众电讯官方公告为准。所有数据优惠均以卡片有效期内使用为限。</div>
</div>
              </div>',-1,0),
(21,3,'46国10gb 无号','有效期1年（365天）',120.00,1,21,'','/uploads/simcardhome/b9a944c17ab9e4d2dd04c62b77087b86.jpeg','<div class="row">
                <div style="border: 2px solid #666; border-radius: 16px; padding: 20px; background: none; max-width: 980px; margin: 0 auto;"><!-- 产品介绍 -->
<div style="background: #2c3e50; color: #fff; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">📡 产品介绍 — 三地 80GB 数据年卡</div>
<div class="tm-card"><strong>三地 120GB 数据年卡</strong> 提供 365 天有效期，包含 <strong>80GB 高速漫游数据</strong>，另含 <strong>香港本地 10GB 数据</strong>。覆盖中国、台湾、澳门及香港，支持实体 SIM 卡，适合长期跨境用户或备用使用。</div>
<!-- 产品特点 -->
<div style="background: #34495e; color: #fff; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">✨ 产品特点</div>
<div class="tm-card">• 支援实体 SIM 卡，适用于支持实体卡的各类手机及设备<br />• 支援 4G / 5G 网络，即插即用<br />• 支援热点分享功能，可分享数据予其他设备<br />• 可透过 WiFi 连接其他装置<br />• 纯数据服务，不包括语音通话<br />• 可使用 WhatsApp、Facebook、Instagram 等平台<br />• 支援微信、支付宝、滴滴、美团、REDnote、高德地图、抖音等中国常用 App<br />• 能浏览全球网站</div>
<!-- 规格参数 -->
<div style="background: #16a085; color: #fff; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">📊 规格参数</div>
<div class="tm-card">
<table class="specs" style="height: 149px;" width="976">
<tbody>
<tr>
<th style="width: 341.475px;">网络制式</th>
<td style="width: 607.061px;">5G / 4G LTE / 3G</td>
</tr>
<tr>
<th style="width: 341.475px;">数据用量</th>
<td style="width: 607.061px;">漫游数据：120GB 高速<br />香港本地数据：10GB</td>
</tr>
<tr>
<th style="width: 341.475px;">公平使用政策</th>
<td style="width: 607.061px;">数据用量达 120GB 后停止</td>
</tr>
<tr>
<th style="width: 341.475px;">APN 设置</th>
<td style="width: 607.061px;">mobile（自动设置）</td>
</tr>
<tr>
<th style="width: 341.475px;">下载速度</th>
<td style="width: 607.061px;">最高 200 Mbps</td>
</tr>
<tr>
<th style="width: 341.475px;">上传速度</th>
<td style="width: 607.061px;">最高 50 Mbps</td>
</tr>
<tr>
<th style="width: 341.475px;">有效期</th>
<td style="width: 607.061px;">365 天，自激活日起计算</td>
</tr>
</tbody>
</table>
</div>
<!-- 使用须知 -->
<div style="background: #8e44ad; color: #fff; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">📱 使用须知</div>
<div class="tm-card">• 数据计算以香港时间 (GMT+8) 00:00 至 23:59 为一日，不足一日亦作一天计<br />• 需使用支持 5G / 4G 频段之设备（如 iOS 16.4+）<br />• 实际速度受设备、系统及网络环境影响<br />• 网络商由系统根据可用性自动分配<br />• 在台湾或香港使用服务前，需先进行实名登记</div>
<!-- 注意事项 -->
<div style="background: #2980b9; color: #fff; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">📎 注意事项</div>
<div class="tm-card">• 产品图片仅供参考，实际包装可能随更新有所不同<br />• 请勿在抵达目的地前插入卡片，以免提前激活<br />• 此卡仅提供数据服务，不支持语音通话及短信功能<br />• 如需通话，请使用 WhatsApp、Telegram 等聊天软件<br />• 支持热点分享，可供多设备使用</div>
<!-- 免责声明 -->
<div style="background: #c0392b; color: #fff; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">⚠️ 免责声明</div>
<div class="tm-card">本文为整理版介绍，实际套餐、资费与条款请以 <strong>Lucky2官网公告</strong> 说明为准。</div>
</div>
              </div>',-1,0),
(22,3,'4地 20gb 无号','有效期1年（365天）',145.00,1,22,'','/uploads/simcardhome/b9a944c17ab9e4d2dd04c62b77087b86.jpeg','<div class="row">
                <div style="border: 2px solid #666; border-radius: 16px; padding: 20px; background: none; max-width: 980px; margin: 0 auto;"><!-- 产品介绍 -->
<div style="background: #2c3e50; color: #fff; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">📡 产品介绍 — 三地 80GB 数据年卡</div>
<div class="tm-card"><strong>三地 120GB 数据年卡</strong> 提供 365 天有效期，包含 <strong>80GB 高速漫游数据</strong>，另含 <strong>香港本地 10GB 数据</strong>。覆盖中国、台湾、澳门及香港，支持实体 SIM 卡，适合长期跨境用户或备用使用。</div>
<!-- 产品特点 -->
<div style="background: #34495e; color: #fff; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">✨ 产品特点</div>
<div class="tm-card">• 支援实体 SIM 卡，适用于支持实体卡的各类手机及设备<br />• 支援 4G / 5G 网络，即插即用<br />• 支援热点分享功能，可分享数据予其他设备<br />• 可透过 WiFi 连接其他装置<br />• 纯数据服务，不包括语音通话<br />• 可使用 WhatsApp、Facebook、Instagram 等平台<br />• 支援微信、支付宝、滴滴、美团、REDnote、高德地图、抖音等中国常用 App<br />• 能浏览全球网站</div>
<!-- 规格参数 -->
<div style="background: #16a085; color: #fff; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">📊 规格参数</div>
<div class="tm-card">
<table class="specs" style="height: 149px;" width="976">
<tbody>
<tr>
<th style="width: 341.475px;">网络制式</th>
<td style="width: 607.061px;">5G / 4G LTE / 3G</td>
</tr>
<tr>
<th style="width: 341.475px;">数据用量</th>
<td style="width: 607.061px;">漫游数据：120GB 高速<br />香港本地数据：10GB</td>
</tr>
<tr>
<th style="width: 341.475px;">公平使用政策</th>
<td style="width: 607.061px;">数据用量达 120GB 后停止</td>
</tr>
<tr>
<th style="width: 341.475px;">APN 设置</th>
<td style="width: 607.061px;">mobile（自动设置）</td>
</tr>
<tr>
<th style="width: 341.475px;">下载速度</th>
<td style="width: 607.061px;">最高 200 Mbps</td>
</tr>
<tr>
<th style="width: 341.475px;">上传速度</th>
<td style="width: 607.061px;">最高 50 Mbps</td>
</tr>
<tr>
<th style="width: 341.475px;">有效期</th>
<td style="width: 607.061px;">365 天，自激活日起计算</td>
</tr>
</tbody>
</table>
</div>
<!-- 使用须知 -->
<div style="background: #8e44ad; color: #fff; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">📱 使用须知</div>
<div class="tm-card">• 数据计算以香港时间 (GMT+8) 00:00 至 23:59 为一日，不足一日亦作一天计<br />• 需使用支持 5G / 4G 频段之设备（如 iOS 16.4+）<br />• 实际速度受设备、系统及网络环境影响<br />• 网络商由系统根据可用性自动分配<br />• 在台湾或香港使用服务前，需先进行实名登记</div>
<!-- 注意事项 -->
<div style="background: #2980b9; color: #fff; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">📎 注意事项</div>
<div class="tm-card">• 产品图片仅供参考，实际包装可能随更新有所不同<br />• 请勿在抵达目的地前插入卡片，以免提前激活<br />• 此卡仅提供数据服务，不支持语音通话及短信功能<br />• 如需通话，请使用 WhatsApp、Telegram 等聊天软件<br />• 支持热点分享，可供多设备使用</div>
<!-- 免责声明 -->
<div style="background: #c0392b; color: #fff; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">⚠️ 免责声明</div>
<div class="tm-card">本文为整理版介绍，实际套餐、资费与条款请以 <strong>Lucky2官网公告</strong> 说明为准。</div>
</div>
              </div>',-1,0),
(23,3,'5地40gb 无号','有效期1年（365天）',172.00,1,23,'','/uploads/simcardhome/b9a944c17ab9e4d2dd04c62b77087b86.jpeg','<div class="row">
                <div style="border: 2px solid #666; border-radius: 16px; padding: 20px; background: none; max-width: 980px; margin: 0 auto;"><!-- 产品介绍 -->
<div style="background: #2c3e50; color: #fff; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">📡 产品介绍 — 三地 80GB 数据年卡</div>
<div class="tm-card"><strong>三地 120GB 数据年卡</strong> 提供 365 天有效期，包含 <strong>80GB 高速漫游数据</strong>，另含 <strong>香港本地 10GB 数据</strong>。覆盖中国、台湾、澳门及香港，支持实体 SIM 卡，适合长期跨境用户或备用使用。</div>
<!-- 产品特点 -->
<div style="background: #34495e; color: #fff; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">✨ 产品特点</div>
<div class="tm-card">• 支援实体 SIM 卡，适用于支持实体卡的各类手机及设备<br />• 支援 4G / 5G 网络，即插即用<br />• 支援热点分享功能，可分享数据予其他设备<br />• 可透过 WiFi 连接其他装置<br />• 纯数据服务，不包括语音通话<br />• 可使用 WhatsApp、Facebook、Instagram 等平台<br />• 支援微信、支付宝、滴滴、美团、REDnote、高德地图、抖音等中国常用 App<br />• 能浏览全球网站</div>
<!-- 规格参数 -->
<div style="background: #16a085; color: #fff; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">📊 规格参数</div>
<div class="tm-card">
<table class="specs" style="height: 149px;" width="976">
<tbody>
<tr>
<th style="width: 341.475px;">网络制式</th>
<td style="width: 607.061px;">5G / 4G LTE / 3G</td>
</tr>
<tr>
<th style="width: 341.475px;">数据用量</th>
<td style="width: 607.061px;">漫游数据：120GB 高速<br />香港本地数据：10GB</td>
</tr>
<tr>
<th style="width: 341.475px;">公平使用政策</th>
<td style="width: 607.061px;">数据用量达 120GB 后停止</td>
</tr>
<tr>
<th style="width: 341.475px;">APN 设置</th>
<td style="width: 607.061px;">mobile（自动设置）</td>
</tr>
<tr>
<th style="width: 341.475px;">下载速度</th>
<td style="width: 607.061px;">最高 200 Mbps</td>
</tr>
<tr>
<th style="width: 341.475px;">上传速度</th>
<td style="width: 607.061px;">最高 50 Mbps</td>
</tr>
<tr>
<th style="width: 341.475px;">有效期</th>
<td style="width: 607.061px;">365 天，自激活日起计算</td>
</tr>
</tbody>
</table>
</div>
<!-- 使用须知 -->
<div style="background: #8e44ad; color: #fff; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">📱 使用须知</div>
<div class="tm-card">• 数据计算以香港时间 (GMT+8) 00:00 至 23:59 为一日，不足一日亦作一天计<br />• 需使用支持 5G / 4G 频段之设备（如 iOS 16.4+）<br />• 实际速度受设备、系统及网络环境影响<br />• 网络商由系统根据可用性自动分配<br />• 在台湾或香港使用服务前，需先进行实名登记</div>
<!-- 注意事项 -->
<div style="background: #2980b9; color: #fff; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">📎 注意事项</div>
<div class="tm-card">• 产品图片仅供参考，实际包装可能随更新有所不同<br />• 请勿在抵达目的地前插入卡片，以免提前激活<br />• 此卡仅提供数据服务，不支持语音通话及短信功能<br />• 如需通话，请使用 WhatsApp、Telegram 等聊天软件<br />• 支持热点分享，可供多设备使用</div>
<!-- 免责声明 -->
<div style="background: #c0392b; color: #fff; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">⚠️ 免责声明</div>
<div class="tm-card">本文为整理版介绍，实际套餐、资费与条款请以 <strong>Lucky2官网公告</strong> 说明为准。</div>
</div>
              </div>',-1,0),
(24,3,'4地60gb 带号码','有效期1年（365天）',305.00,1,24,'','/uploads/simcardhome/b9a944c17ab9e4d2dd04c62b77087b86.jpeg','<div class="row">
                <div style="border: 2px solid #666; border-radius: 16px; padding: 20px; background: none; max-width: 980px; margin: 0 auto;"><!-- 产品介绍 -->
<div style="background: #2c3e50; color: #fff; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">📡 产品介绍 — 三地 80GB 数据年卡</div>
<div class="tm-card"><strong>三地 120GB 数据年卡</strong> 提供 365 天有效期，包含 <strong>80GB 高速漫游数据</strong>，另含 <strong>香港本地 10GB 数据</strong>。覆盖中国、台湾、澳门及香港，支持实体 SIM 卡，适合长期跨境用户或备用使用。</div>
<!-- 产品特点 -->
<div style="background: #34495e; color: #fff; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">✨ 产品特点</div>
<div class="tm-card">• 支援实体 SIM 卡，适用于支持实体卡的各类手机及设备<br />• 支援 4G / 5G 网络，即插即用<br />• 支援热点分享功能，可分享数据予其他设备<br />• 可透过 WiFi 连接其他装置<br />• 纯数据服务，不包括语音通话<br />• 可使用 WhatsApp、Facebook、Instagram 等平台<br />• 支援微信、支付宝、滴滴、美团、REDnote、高德地图、抖音等中国常用 App<br />• 能浏览全球网站</div>
<!-- 规格参数 -->
<div style="background: #16a085; color: #fff; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">📊 规格参数</div>
<div class="tm-card">
<table class="specs" style="height: 149px;" width="976">
<tbody>
<tr>
<th style="width: 341.475px;">网络制式</th>
<td style="width: 607.061px;">5G / 4G LTE / 3G</td>
</tr>
<tr>
<th style="width: 341.475px;">数据用量</th>
<td style="width: 607.061px;">漫游数据：120GB 高速<br />香港本地数据：10GB</td>
</tr>
<tr>
<th style="width: 341.475px;">公平使用政策</th>
<td style="width: 607.061px;">数据用量达 120GB 后停止</td>
</tr>
<tr>
<th style="width: 341.475px;">APN 设置</th>
<td style="width: 607.061px;">mobile（自动设置）</td>
</tr>
<tr>
<th style="width: 341.475px;">下载速度</th>
<td style="width: 607.061px;">最高 200 Mbps</td>
</tr>
<tr>
<th style="width: 341.475px;">上传速度</th>
<td style="width: 607.061px;">最高 50 Mbps</td>
</tr>
<tr>
<th style="width: 341.475px;">有效期</th>
<td style="width: 607.061px;">365 天，自激活日起计算</td>
</tr>
</tbody>
</table>
</div>
<!-- 使用须知 -->
<div style="background: #8e44ad; color: #fff; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">📱 使用须知</div>
<div class="tm-card">• 数据计算以香港时间 (GMT+8) 00:00 至 23:59 为一日，不足一日亦作一天计<br />• 需使用支持 5G / 4G 频段之设备（如 iOS 16.4+）<br />• 实际速度受设备、系统及网络环境影响<br />• 网络商由系统根据可用性自动分配<br />• 在台湾或香港使用服务前，需先进行实名登记</div>
<!-- 注意事项 -->
<div style="background: #2980b9; color: #fff; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">📎 注意事项</div>
<div class="tm-card">• 产品图片仅供参考，实际包装可能随更新有所不同<br />• 请勿在抵达目的地前插入卡片，以免提前激活<br />• 此卡仅提供数据服务，不支持语音通话及短信功能<br />• 如需通话，请使用 WhatsApp、Telegram 等聊天软件<br />• 支持热点分享，可供多设备使用</div>
<!-- 免责声明 -->
<div style="background: #c0392b; color: #fff; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">⚠️ 免责声明</div>
<div class="tm-card">本文为整理版介绍，实际套餐、资费与条款请以 <strong>Lucky2官网公告</strong> 说明为准。</div>
</div>
              </div>',-1,0),
(25,3,'20国60gb 无号','有效期1年（365天）',280.00,1,25,'','/uploads/simcardhome/b9a944c17ab9e4d2dd04c62b77087b86.jpeg','<div class="row">
                <div style="border: 2px solid #666; border-radius: 16px; padding: 20px; background: none; max-width: 980px; margin: 0 auto;"><!-- 产品介绍 -->
<div style="background: #2c3e50; color: #fff; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">📡 产品介绍 — 三地 80GB 数据年卡</div>
<div class="tm-card"><strong>三地 120GB 数据年卡</strong> 提供 365 天有效期，包含 <strong>80GB 高速漫游数据</strong>，另含 <strong>香港本地 10GB 数据</strong>。覆盖中国、台湾、澳门及香港，支持实体 SIM 卡，适合长期跨境用户或备用使用。</div>
<!-- 产品特点 -->
<div style="background: #34495e; color: #fff; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">✨ 产品特点</div>
<div class="tm-card">• 支援实体 SIM 卡，适用于支持实体卡的各类手机及设备<br />• 支援 4G / 5G 网络，即插即用<br />• 支援热点分享功能，可分享数据予其他设备<br />• 可透过 WiFi 连接其他装置<br />• 纯数据服务，不包括语音通话<br />• 可使用 WhatsApp、Facebook、Instagram 等平台<br />• 支援微信、支付宝、滴滴、美团、REDnote、高德地图、抖音等中国常用 App<br />• 能浏览全球网站</div>
<!-- 规格参数 -->
<div style="background: #16a085; color: #fff; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">📊 规格参数</div>
<div class="tm-card">
<table class="specs" style="height: 149px;" width="976">
<tbody>
<tr>
<th style="width: 341.475px;">网络制式</th>
<td style="width: 607.061px;">5G / 4G LTE / 3G</td>
</tr>
<tr>
<th style="width: 341.475px;">数据用量</th>
<td style="width: 607.061px;">漫游数据：120GB 高速<br />香港本地数据：10GB</td>
</tr>
<tr>
<th style="width: 341.475px;">公平使用政策</th>
<td style="width: 607.061px;">数据用量达 120GB 后停止</td>
</tr>
<tr>
<th style="width: 341.475px;">APN 设置</th>
<td style="width: 607.061px;">mobile（自动设置）</td>
</tr>
<tr>
<th style="width: 341.475px;">下载速度</th>
<td style="width: 607.061px;">最高 200 Mbps</td>
</tr>
<tr>
<th style="width: 341.475px;">上传速度</th>
<td style="width: 607.061px;">最高 50 Mbps</td>
</tr>
<tr>
<th style="width: 341.475px;">有效期</th>
<td style="width: 607.061px;">365 天，自激活日起计算</td>
</tr>
</tbody>
</table>
</div>
<!-- 使用须知 -->
<div style="background: #8e44ad; color: #fff; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">📱 使用须知</div>
<div class="tm-card">• 数据计算以香港时间 (GMT+8) 00:00 至 23:59 为一日，不足一日亦作一天计<br />• 需使用支持 5G / 4G 频段之设备（如 iOS 16.4+）<br />• 实际速度受设备、系统及网络环境影响<br />• 网络商由系统根据可用性自动分配<br />• 在台湾或香港使用服务前，需先进行实名登记</div>
<!-- 注意事项 -->
<div style="background: #2980b9; color: #fff; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">📎 注意事项</div>
<div class="tm-card">• 产品图片仅供参考，实际包装可能随更新有所不同<br />• 请勿在抵达目的地前插入卡片，以免提前激活<br />• 此卡仅提供数据服务，不支持语音通话及短信功能<br />• 如需通话，请使用 WhatsApp、Telegram 等聊天软件<br />• 支持热点分享，可供多设备使用</div>
<!-- 免责声明 -->
<div style="background: #c0392b; color: #fff; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">⚠️ 免责声明</div>
<div class="tm-card">本文为整理版介绍，实际套餐、资费与条款请以 <strong>Lucky2官网公告</strong> 说明为准。</div>
</div>
              </div>',-1,0),
(26,3,'3地80gb 无号','有效期1年（365天）',305.00,1,26,'','/uploads/simcardhome/b9a944c17ab9e4d2dd04c62b77087b86.jpeg','<div class="row">
                <div style="border: 2px solid #666; border-radius: 16px; padding: 20px; background: none; max-width: 980px; margin: 0 auto;"><!-- 产品介绍 -->
<div style="background: #2c3e50; color: #fff; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">📡 产品介绍 — 三地 80GB 数据年卡</div>
<div class="tm-card"><strong>三地 120GB 数据年卡</strong> 提供 365 天有效期，包含 <strong>80GB 高速漫游数据</strong>，另含 <strong>香港本地 10GB 数据</strong>。覆盖中国、台湾、澳门及香港，支持实体 SIM 卡，适合长期跨境用户或备用使用。</div>
<!-- 产品特点 -->
<div style="background: #34495e; color: #fff; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">✨ 产品特点</div>
<div class="tm-card">• 支援实体 SIM 卡，适用于支持实体卡的各类手机及设备<br />• 支援 4G / 5G 网络，即插即用<br />• 支援热点分享功能，可分享数据予其他设备<br />• 可透过 WiFi 连接其他装置<br />• 纯数据服务，不包括语音通话<br />• 可使用 WhatsApp、Facebook、Instagram 等平台<br />• 支援微信、支付宝、滴滴、美团、REDnote、高德地图、抖音等中国常用 App<br />• 能浏览全球网站</div>
<!-- 规格参数 -->
<div style="background: #16a085; color: #fff; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">📊 规格参数</div>
<div class="tm-card">
<table class="specs" style="height: 149px;" width="976">
<tbody>
<tr>
<th style="width: 341.475px;">网络制式</th>
<td style="width: 607.061px;">5G / 4G LTE / 3G</td>
</tr>
<tr>
<th style="width: 341.475px;">数据用量</th>
<td style="width: 607.061px;">漫游数据：120GB 高速<br />香港本地数据：10GB</td>
</tr>
<tr>
<th style="width: 341.475px;">公平使用政策</th>
<td style="width: 607.061px;">数据用量达 120GB 后停止</td>
</tr>
<tr>
<th style="width: 341.475px;">APN 设置</th>
<td style="width: 607.061px;">mobile（自动设置）</td>
</tr>
<tr>
<th style="width: 341.475px;">下载速度</th>
<td style="width: 607.061px;">最高 200 Mbps</td>
</tr>
<tr>
<th style="width: 341.475px;">上传速度</th>
<td style="width: 607.061px;">最高 50 Mbps</td>
</tr>
<tr>
<th style="width: 341.475px;">有效期</th>
<td style="width: 607.061px;">365 天，自激活日起计算</td>
</tr>
</tbody>
</table>
</div>
<!-- 使用须知 -->
<div style="background: #8e44ad; color: #fff; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">📱 使用须知</div>
<div class="tm-card">• 数据计算以香港时间 (GMT+8) 00:00 至 23:59 为一日，不足一日亦作一天计<br />• 需使用支持 5G / 4G 频段之设备（如 iOS 16.4+）<br />• 实际速度受设备、系统及网络环境影响<br />• 网络商由系统根据可用性自动分配<br />• 在台湾或香港使用服务前，需先进行实名登记</div>
<!-- 注意事项 -->
<div style="background: #2980b9; color: #fff; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">📎 注意事项</div>
<div class="tm-card">• 产品图片仅供参考，实际包装可能随更新有所不同<br />• 请勿在抵达目的地前插入卡片，以免提前激活<br />• 此卡仅提供数据服务，不支持语音通话及短信功能<br />• 如需通话，请使用 WhatsApp、Telegram 等聊天软件<br />• 支持热点分享，可供多设备使用</div>
<!-- 免责声明 -->
<div style="background: #c0392b; color: #fff; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">⚠️ 免责声明</div>
<div class="tm-card">本文为整理版介绍，实际套餐、资费与条款请以 <strong>Lucky2官网公告</strong> 说明为准。</div>
</div>
              </div>',-1,0),
(27,3,'3地120gb 无号','有效期1年（365天）',445.00,1,27,'','/uploads/simcardhome/b9a944c17ab9e4d2dd04c62b77087b86.jpeg','<div class="row">
                <div style="border: 2px solid #666; border-radius: 16px; padding: 20px; background: none; max-width: 980px; margin: 0 auto;"><!-- 产品介绍 -->
<div style="background: #2c3e50; color: #fff; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">📡 产品介绍 — 三地 80GB 数据年卡</div>
<div class="tm-card"><strong>三地 120GB 数据年卡</strong> 提供 365 天有效期，包含 <strong>80GB 高速漫游数据</strong>，另含 <strong>香港本地 10GB 数据</strong>。覆盖中国、台湾、澳门及香港，支持实体 SIM 卡，适合长期跨境用户或备用使用。</div>
<!-- 产品特点 -->
<div style="background: #34495e; color: #fff; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">✨ 产品特点</div>
<div class="tm-card">• 支援实体 SIM 卡，适用于支持实体卡的各类手机及设备<br />• 支援 4G / 5G 网络，即插即用<br />• 支援热点分享功能，可分享数据予其他设备<br />• 可透过 WiFi 连接其他装置<br />• 纯数据服务，不包括语音通话<br />• 可使用 WhatsApp、Facebook、Instagram 等平台<br />• 支援微信、支付宝、滴滴、美团、REDnote、高德地图、抖音等中国常用 App<br />• 能浏览全球网站</div>
<!-- 规格参数 -->
<div style="background: #16a085; color: #fff; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">📊 规格参数</div>
<div class="tm-card">
<table class="specs" style="height: 149px;" width="976">
<tbody>
<tr>
<th style="width: 341.475px;">网络制式</th>
<td style="width: 607.061px;">5G / 4G LTE / 3G</td>
</tr>
<tr>
<th style="width: 341.475px;">数据用量</th>
<td style="width: 607.061px;">漫游数据：120GB 高速<br />香港本地数据：10GB</td>
</tr>
<tr>
<th style="width: 341.475px;">公平使用政策</th>
<td style="width: 607.061px;">数据用量达 120GB 后停止</td>
</tr>
<tr>
<th style="width: 341.475px;">APN 设置</th>
<td style="width: 607.061px;">mobile（自动设置）</td>
</tr>
<tr>
<th style="width: 341.475px;">下载速度</th>
<td style="width: 607.061px;">最高 200 Mbps</td>
</tr>
<tr>
<th style="width: 341.475px;">上传速度</th>
<td style="width: 607.061px;">最高 50 Mbps</td>
</tr>
<tr>
<th style="width: 341.475px;">有效期</th>
<td style="width: 607.061px;">365 天，自激活日起计算</td>
</tr>
</tbody>
</table>
</div>
<!-- 使用须知 -->
<div style="background: #8e44ad; color: #fff; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">📱 使用须知</div>
<div class="tm-card">• 数据计算以香港时间 (GMT+8) 00:00 至 23:59 为一日，不足一日亦作一天计<br />• 需使用支持 5G / 4G 频段之设备（如 iOS 16.4+）<br />• 实际速度受设备、系统及网络环境影响<br />• 网络商由系统根据可用性自动分配<br />• 在台湾或香港使用服务前，需先进行实名登记</div>
<!-- 注意事项 -->
<div style="background: #2980b9; color: #fff; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">📎 注意事项</div>
<div class="tm-card">• 产品图片仅供参考，实际包装可能随更新有所不同<br />• 请勿在抵达目的地前插入卡片，以免提前激活<br />• 此卡仅提供数据服务，不支持语音通话及短信功能<br />• 如需通话，请使用 WhatsApp、Telegram 等聊天软件<br />• 支持热点分享，可供多设备使用</div>
<!-- 免责声明 -->
<div style="background: #c0392b; color: #fff; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">⚠️ 免责声明</div>
<div class="tm-card">本文为整理版介绍，实际套餐、资费与条款请以 <strong>Lucky2官网公告</strong> 说明为准。</div>
</div>
              </div>',-1,0),
(28,3,'亚太15gb无号码','有效期365天',155.00,1,28,'','/uploads/simcardhome/b9a944c17ab9e4d2dd04c62b77087b86.jpeg','<div class="row">
                <div style="border: 2px solid #666; border-radius: 16px; padding: 20px; background: none; max-width: 980px; margin: 0 auto;"><!-- 产品介绍 -->
<div style="background: #2c3e50; color: #fff; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">📡 产品介绍 — 三地 80GB 数据年卡</div>
<div class="tm-card"><strong>三地 120GB 数据年卡</strong> 提供 365 天有效期，包含 <strong>80GB 高速漫游数据</strong>，另含 <strong>香港本地 10GB 数据</strong>。覆盖中国、台湾、澳门及香港，支持实体 SIM 卡，适合长期跨境用户或备用使用。</div>
<!-- 产品特点 -->
<div style="background: #34495e; color: #fff; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">✨ 产品特点</div>
<div class="tm-card">• 支援实体 SIM 卡，适用于支持实体卡的各类手机及设备<br />• 支援 4G / 5G 网络，即插即用<br />• 支援热点分享功能，可分享数据予其他设备<br />• 可透过 WiFi 连接其他装置<br />• 纯数据服务，不包括语音通话<br />• 可使用 WhatsApp、Facebook、Instagram 等平台<br />• 支援微信、支付宝、滴滴、美团、REDnote、高德地图、抖音等中国常用 App<br />• 能浏览全球网站</div>
<!-- 规格参数 -->
<div style="background: #16a085; color: #fff; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">📊 规格参数</div>
<div class="tm-card">
<table class="specs" style="height: 149px;" width="976">
<tbody>
<tr>
<th style="width: 341.475px;">网络制式</th>
<td style="width: 607.061px;">5G / 4G LTE / 3G</td>
</tr>
<tr>
<th style="width: 341.475px;">数据用量</th>
<td style="width: 607.061px;">漫游数据：120GB 高速<br />香港本地数据：10GB</td>
</tr>
<tr>
<th style="width: 341.475px;">公平使用政策</th>
<td style="width: 607.061px;">数据用量达 120GB 后停止</td>
</tr>
<tr>
<th style="width: 341.475px;">APN 设置</th>
<td style="width: 607.061px;">mobile（自动设置）</td>
</tr>
<tr>
<th style="width: 341.475px;">下载速度</th>
<td style="width: 607.061px;">最高 200 Mbps</td>
</tr>
<tr>
<th style="width: 341.475px;">上传速度</th>
<td style="width: 607.061px;">最高 50 Mbps</td>
</tr>
<tr>
<th style="width: 341.475px;">有效期</th>
<td style="width: 607.061px;">365 天，自激活日起计算</td>
</tr>
</tbody>
</table>
</div>
<!-- 使用须知 -->
<div style="background: #8e44ad; color: #fff; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">📱 使用须知</div>
<div class="tm-card">• 数据计算以香港时间 (GMT+8) 00:00 至 23:59 为一日，不足一日亦作一天计<br />• 需使用支持 5G / 4G 频段之设备（如 iOS 16.4+）<br />• 实际速度受设备、系统及网络环境影响<br />• 网络商由系统根据可用性自动分配<br />• 在台湾或香港使用服务前，需先进行实名登记</div>
<!-- 注意事项 -->
<div style="background: #2980b9; color: #fff; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">📎 注意事项</div>
<div class="tm-card">• 产品图片仅供参考，实际包装可能随更新有所不同<br />• 请勿在抵达目的地前插入卡片，以免提前激活<br />• 此卡仅提供数据服务，不支持语音通话及短信功能<br />• 如需通话，请使用 WhatsApp、Telegram 等聊天软件<br />• 支持热点分享，可供多设备使用</div>
<!-- 免责声明 -->
<div style="background: #c0392b; color: #fff; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">⚠️ 免责声明</div>
<div class="tm-card">本文为整理版介绍，实际套餐、资费与条款请以 <strong>Lucky2官网公告</strong> 说明为准。</div>
</div>
              </div>',-1,0),
(29,4,'40国18gb无号','有效期1年（365天）',138.00,1,29,'','/uploads/simcardhome/b9a944c17ab9e4d2dd04c62b77087b86.jpeg','<div class="row">
                <div style="border: 2px solid #666; border-radius: 16px; padding: 20px; background: none; max-width: 980px; margin: 0 auto;"><!-- 产品介绍 -->
<div style="background: #2c3e50; color: #fff; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">📡 产品介绍 — 三地 80GB 数据年卡</div>
<div class="tm-card"><strong>三地 120GB 数据年卡</strong> 提供 365 天有效期，包含 <strong>80GB 高速漫游数据</strong>，另含 <strong>香港本地 10GB 数据</strong>。覆盖中国、台湾、澳门及香港，支持实体 SIM 卡，适合长期跨境用户或备用使用。</div>
<!-- 产品特点 -->
<div style="background: #34495e; color: #fff; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">✨ 产品特点</div>
<div class="tm-card">• 支援实体 SIM 卡，适用于支持实体卡的各类手机及设备<br />• 支援 4G / 5G 网络，即插即用<br />• 支援热点分享功能，可分享数据予其他设备<br />• 可透过 WiFi 连接其他装置<br />• 纯数据服务，不包括语音通话<br />• 可使用 WhatsApp、Facebook、Instagram 等平台<br />• 支援微信、支付宝、滴滴、美团、REDnote、高德地图、抖音等中国常用 App<br />• 能浏览全球网站</div>
<!-- 规格参数 -->
<div style="background: #16a085; color: #fff; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">📊 规格参数</div>
<div class="tm-card">
<table class="specs" style="height: 149px;" width="976">
<tbody>
<tr>
<th style="width: 341.475px;">网络制式</th>
<td style="width: 607.061px;">5G / 4G LTE / 3G</td>
</tr>
<tr>
<th style="width: 341.475px;">数据用量</th>
<td style="width: 607.061px;">漫游数据：120GB 高速<br />香港本地数据：10GB</td>
</tr>
<tr>
<th style="width: 341.475px;">公平使用政策</th>
<td style="width: 607.061px;">数据用量达 120GB 后停止</td>
</tr>
<tr>
<th style="width: 341.475px;">APN 设置</th>
<td style="width: 607.061px;">mobile（自动设置）</td>
</tr>
<tr>
<th style="width: 341.475px;">下载速度</th>
<td style="width: 607.061px;">最高 200 Mbps</td>
</tr>
<tr>
<th style="width: 341.475px;">上传速度</th>
<td style="width: 607.061px;">最高 50 Mbps</td>
</tr>
<tr>
<th style="width: 341.475px;">有效期</th>
<td style="width: 607.061px;">365 天，自激活日起计算</td>
</tr>
</tbody>
</table>
</div>
<!-- 使用须知 -->
<div style="background: #8e44ad; color: #fff; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">📱 使用须知</div>
<div class="tm-card">• 数据计算以香港时间 (GMT+8) 00:00 至 23:59 为一日，不足一日亦作一天计<br />• 需使用支持 5G / 4G 频段之设备（如 iOS 16.4+）<br />• 实际速度受设备、系统及网络环境影响<br />• 网络商由系统根据可用性自动分配<br />• 在台湾或香港使用服务前，需先进行实名登记</div>
<!-- 注意事项 -->
<div style="background: #2980b9; color: #fff; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">📎 注意事项</div>
<div class="tm-card">• 产品图片仅供参考，实际包装可能随更新有所不同<br />• 请勿在抵达目的地前插入卡片，以免提前激活<br />• 此卡仅提供数据服务，不支持语音通话及短信功能<br />• 如需通话，请使用 WhatsApp、Telegram 等聊天软件<br />• 支持热点分享，可供多设备使用</div>
<!-- 免责声明 -->
<div style="background: #c0392b; color: #fff; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">⚠️ 免责声明</div>
<div class="tm-card">本文为整理版介绍，实际套餐、资费与条款请以 <strong>Lucky2官网公告</strong> 说明为准。</div>
</div>
              </div>',-1,0),
(30,4,'9国28gb 无号','有效期1年（365天）',176.00,1,30,'移动网络','/uploads/simcardhome/b9a944c17ab9e4d2dd04c62b77087b86.jpeg','<div class="row">
                <div style="border: 2px solid #666; border-radius: 16px; padding: 20px; background: none; max-width: 980px; margin: 0 auto;"><!-- 产品介绍 -->
<div style="background: #2c3e50; color: #fff; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">📡 产品介绍 — 三地 80GB 数据年卡</div>
<div class="tm-card"><strong>三地 120GB 数据年卡</strong> 提供 365 天有效期，包含 <strong>80GB 高速漫游数据</strong>，另含 <strong>香港本地 10GB 数据</strong>。覆盖中国、台湾、澳门及香港，支持实体 SIM 卡，适合长期跨境用户或备用使用。</div>
<!-- 产品特点 -->
<div style="background: #34495e; color: #fff; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">✨ 产品特点</div>
<div class="tm-card">• 支援实体 SIM 卡，适用于支持实体卡的各类手机及设备<br />• 支援 4G / 5G 网络，即插即用<br />• 支援热点分享功能，可分享数据予其他设备<br />• 可透过 WiFi 连接其他装置<br />• 纯数据服务，不包括语音通话<br />• 可使用 WhatsApp、Facebook、Instagram 等平台<br />• 支援微信、支付宝、滴滴、美团、REDnote、高德地图、抖音等中国常用 App<br />• 能浏览全球网站</div>
<!-- 规格参数 -->
<div style="background: #16a085; color: #fff; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">📊 规格参数</div>
<div class="tm-card">
<table class="specs" style="height: 149px;" width="976">
<tbody>
<tr>
<th style="width: 341.475px;">网络制式</th>
<td style="width: 607.061px;">5G / 4G LTE / 3G</td>
</tr>
<tr>
<th style="width: 341.475px;">数据用量</th>
<td style="width: 607.061px;">漫游数据：120GB 高速<br />香港本地数据：10GB</td>
</tr>
<tr>
<th style="width: 341.475px;">公平使用政策</th>
<td style="width: 607.061px;">数据用量达 120GB 后停止</td>
</tr>
<tr>
<th style="width: 341.475px;">APN 设置</th>
<td style="width: 607.061px;">mobile（自动设置）</td>
</tr>
<tr>
<th style="width: 341.475px;">下载速度</th>
<td style="width: 607.061px;">最高 200 Mbps</td>
</tr>
<tr>
<th style="width: 341.475px;">上传速度</th>
<td style="width: 607.061px;">最高 50 Mbps</td>
</tr>
<tr>
<th style="width: 341.475px;">有效期</th>
<td style="width: 607.061px;">365 天，自激活日起计算</td>
</tr>
</tbody>
</table>
</div>
<!-- 使用须知 -->
<div style="background: #8e44ad; color: #fff; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">📱 使用须知</div>
<div class="tm-card">• 数据计算以香港时间 (GMT+8) 00:00 至 23:59 为一日，不足一日亦作一天计<br />• 需使用支持 5G / 4G 频段之设备（如 iOS 16.4+）<br />• 实际速度受设备、系统及网络环境影响<br />• 网络商由系统根据可用性自动分配<br />• 在台湾或香港使用服务前，需先进行实名登记</div>
<!-- 注意事项 -->
<div style="background: #2980b9; color: #fff; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">📎 注意事项</div>
<div class="tm-card">• 产品图片仅供参考，实际包装可能随更新有所不同<br />• 请勿在抵达目的地前插入卡片，以免提前激活<br />• 此卡仅提供数据服务，不支持语音通话及短信功能<br />• 如需通话，请使用 WhatsApp、Telegram 等聊天软件<br />• 支持热点分享，可供多设备使用</div>
<!-- 免责声明 -->
<div style="background: #c0392b; color: #fff; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">⚠️ 免责声明</div>
<div class="tm-card">本文为整理版介绍，实际套餐、资费与条款请以 <strong>Lucky2官网公告</strong> 说明为准。</div>
</div>
              </div>',-1,0),
(31,4,'13国38gb 无号','有效期1年（365天）',176.00,1,31,'联通网络','/uploads/simcardhome/b9a944c17ab9e4d2dd04c62b77087b86.jpeg','<div class="row">
                <div style="border: 2px solid #666; border-radius: 16px; padding: 20px; background: none; max-width: 980px; margin: 0 auto;"><!-- 产品介绍 -->
<div style="background: #2c3e50; color: #fff; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">📡 产品介绍 — 三地 80GB 数据年卡</div>
<div class="tm-card"><strong>三地 120GB 数据年卡</strong> 提供 365 天有效期，包含 <strong>80GB 高速漫游数据</strong>，另含 <strong>香港本地 10GB 数据</strong>。覆盖中国、台湾、澳门及香港，支持实体 SIM 卡，适合长期跨境用户或备用使用。</div>
<!-- 产品特点 -->
<div style="background: #34495e; color: #fff; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">✨ 产品特点</div>
<div class="tm-card">• 支援实体 SIM 卡，适用于支持实体卡的各类手机及设备<br />• 支援 4G / 5G 网络，即插即用<br />• 支援热点分享功能，可分享数据予其他设备<br />• 可透过 WiFi 连接其他装置<br />• 纯数据服务，不包括语音通话<br />• 可使用 WhatsApp、Facebook、Instagram 等平台<br />• 支援微信、支付宝、滴滴、美团、REDnote、高德地图、抖音等中国常用 App<br />• 能浏览全球网站</div>
<!-- 规格参数 -->
<div style="background: #16a085; color: #fff; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">📊 规格参数</div>
<div class="tm-card">
<table class="specs" style="height: 149px;" width="976">
<tbody>
<tr>
<th style="width: 341.475px;">网络制式</th>
<td style="width: 607.061px;">5G / 4G LTE / 3G</td>
</tr>
<tr>
<th style="width: 341.475px;">数据用量</th>
<td style="width: 607.061px;">漫游数据：120GB 高速<br />香港本地数据：10GB</td>
</tr>
<tr>
<th style="width: 341.475px;">公平使用政策</th>
<td style="width: 607.061px;">数据用量达 120GB 后停止</td>
</tr>
<tr>
<th style="width: 341.475px;">APN 设置</th>
<td style="width: 607.061px;">mobile（自动设置）</td>
</tr>
<tr>
<th style="width: 341.475px;">下载速度</th>
<td style="width: 607.061px;">最高 200 Mbps</td>
</tr>
<tr>
<th style="width: 341.475px;">上传速度</th>
<td style="width: 607.061px;">最高 50 Mbps</td>
</tr>
<tr>
<th style="width: 341.475px;">有效期</th>
<td style="width: 607.061px;">365 天，自激活日起计算</td>
</tr>
</tbody>
</table>
</div>
<!-- 使用须知 -->
<div style="background: #8e44ad; color: #fff; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">📱 使用须知</div>
<div class="tm-card">• 数据计算以香港时间 (GMT+8) 00:00 至 23:59 为一日，不足一日亦作一天计<br />• 需使用支持 5G / 4G 频段之设备（如 iOS 16.4+）<br />• 实际速度受设备、系统及网络环境影响<br />• 网络商由系统根据可用性自动分配<br />• 在台湾或香港使用服务前，需先进行实名登记</div>
<!-- 注意事项 -->
<div style="background: #2980b9; color: #fff; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">📎 注意事项</div>
<div class="tm-card">• 产品图片仅供参考，实际包装可能随更新有所不同<br />• 请勿在抵达目的地前插入卡片，以免提前激活<br />• 此卡仅提供数据服务，不支持语音通话及短信功能<br />• 如需通话，请使用 WhatsApp、Telegram 等聊天软件<br />• 支持热点分享，可供多设备使用</div>
<!-- 免责声明 -->
<div style="background: #c0392b; color: #fff; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">⚠️ 免责声明</div>
<div class="tm-card">本文为整理版介绍，实际套餐、资费与条款请以 <strong>Lucky2官网公告</strong> 说明为准。</div>
</div>
              </div>',-1,0),
(32,7,'Mysim','',88.00,1,32,'需自行登记','','',-1,0),
(33,7,'数码通16gb（8+8) 年带号','',132.00,1,33,'111359#','','',-1,0),
(34,7,'和记万能卡20g带号','有效期395天',150.00,1,34,'##107#','/uploads/simcardhome/80c677fadf79aa686ef82ae93a534d0c.jpeg','<div class="row">
                <div style="border: 1px solid #ccc; border-radius: 12px; padding: 12px;">
<div style="background-color: #1976d2; color: #fff; text-shadow: 1px 1px 2px #000; border-radius: 6px; padding: 6px; margin-bottom: 10px;">📶 运营商介绍</div>
<p style="margin: 0 0 12px 0;">&ldquo;国际万能卡&rdquo;由 3HK（Three Hong Kong）或 SIM World 等授权渠道发售，依托香港 Three 网络，覆盖港澳及内地多地漫游。</p>
<div style="background-color: #388e3c; color: #fff; text-shadow: 1px 1px 2px #000; border-radius: 6px; padding: 6px; margin-bottom: 10px;">✨ 产品亮点</div>
<p style="margin: 0 0 12px 0;">&bull; 一卡四地用：中国，香港，澳门，台湾 通用；<br />&bull; 大中华地区漫游：20 GB 通用流量；<br />&bull; 2000 分钟香港本地通话；<br />&bull; 超长有效：395 天使用期；<br />&bull; 实体卡，更换设备更方便。</p>
<div style="background-color: #fbc02d; color: #fff; text-shadow: 1px 1px 2px #000; border-radius: 6px; padding: 6px; margin-bottom: 10px;">💳 卡内包含</div>
<p style="margin: 0 0 12px 0;">&bull; 面值：HK$238<br />&bull; 漫游流量：20 GB（大中华地区通用）<br />&bull; 香港本地通话：2000 分钟<br />&bull; 有效期：395 天，到期后可充值续期。（如有变更以运营商政策为准）</p>
<div style="background-color: #d32f2f; color: #fff; text-shadow: 1px 1px 2px #000; border-radius: 6px; padding: 6px; margin-bottom: 10px;">🔒 保号指南</div>
<p style="margin: 0 0 12px 0;">&bull; 如不开通任何套餐，最低仅需续费 HK$50 即可延长 365 天有效；<br />&bull; 建议在有效期届满前通过官方渠道充值，避免号码停机。</p>
<div style="background-color: #0288d1; color: #fff; text-shadow: 1px 1px 2px #000; border-radius: 6px; padding: 6px; margin-bottom: 10px;">🌐 中国内地漫游资费</div>
<p style="margin: 0 0 12px 0;">&bull; 漫游数据：中国内地使用套餐内数据，无需额外付费；<br />&bull; 漫游通话：接听 HK$ 0.9 / 分钟；拨打 HK$ 8&nbsp;/ 分钟；<br />&bull; 短信资费：接收免费，发送 HK$ 1.8 / 条；<br />&bull; 使用内地网络无需翻墙，数据直连香港 IP。<br />&bull; 续订365日 21GB 通用流量 仅需 HK$198。</p>
<div style="background-color: #7b1fa2; color: #fff; text-shadow: 1px 1px 2px #000; border-radius: 6px; padding: 6px; margin-bottom: 10px;">📝 实名登记要求</div>
<p style="margin: 0 0 12px 0;">&bull; 根据运营商政策要求，在香港及台湾以外地区使用的暂无需登记。（此信息可能因未及时更新存在滞后，如需及时信息请与运营商核对）；</p>
<div style="background-color: #388e3c; color: #fff; text-shadow: 1px 1px 2px #000; border-radius: 6px; padding: 6px; margin-bottom: 10px;">🔄 充值与自助服务</div>
<p style="margin: 0 0 12px 0;">&bull; 官方 App、官网及 USSD（*158#）自助充值；<br />&bull; 官方支持信用卡、支付宝 HK、WeChat Pay 等多种支付方式，也可联系本店代充；<br />&bull; App 内可一键续期、查余量与管理副号服务。</p>
<div style="background-color: #e53935; color: #fff; text-shadow: 1px 1px 2px #000; border-radius: 6px; padding: 6px; margin-bottom: 10px;">⚠️ 免责声明</div>
<p style="margin: 0 0 12px 0;">本信息仅供内部参考，实际资费与服务以官方最新公告及系统显示为准。</p>
<div style="background-color: #00897b; color: #fff; text-shadow: 1px 1px 2px #000; border-radius: 6px; padding: 6px;">📢 转载说明</div>
<p style="margin: 0;">本文内容仅限于内部交流，如需转载请注明出处：store.qiuye.fun.com</p>
</div>
              </div>',-1,0),
(35,7,'Csl 15gb年带号','',142.00,1,35,'*109#','/uploads/simcardhome/b57842787938b531b8fc437e925b658c.jpeg','<div class="row">
                <p><img style="display: block; margin-left: auto; margin-right: auto;" src="https://www.hkcsl.com/u/cms/pccw/upload/183/prepaid-banner--tc-02.jpg" alt="" width="1000" /></p>
<div style="border: 2px solid #666; border-radius: 16px; padding: 20px; background: none; max-width: 980px; margin: 0 auto;"><!-- 1. 产品介绍 -->
<div style="background: #2c3e50; color: #fff; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">📡 产品介绍 — CSL HK Mobi 中澳台储值卡（365日版）</div>
<div class="tm-card"><strong>CSL HK Mobi 中澳台储值卡</strong> 提供香港本地号码，支持语音、短信和数据服务。</div>
<div class="tm-card">卡为官方原版<strong>未激活</strong>状态，发货后由用户插卡自行激活，有效期最长 <strong>365 天</strong>。</div>
<div class="tm-card">本店仅已测试短信免费接收功能正常，其他收费功能需自行测试，此为eSIM版。</div>
<!-- 2. 套餐详情 -->
<div style="background: #34495e; color: #fff; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">✨ 套餐详情（HK Mobi 365日）</div>
<div class="tm-card">• 本地数据：香港本地25GB / 365 日（速度最高 42Mbps）<br />• 漫游数据：中国大陆、澳门、台湾共 15GB / 365 日<br />• 本地通话：2000 分钟 / 365 日<br />• 短信服务：支持收发本地与国际短信（接收免费，发送需自费测试）<br />• 套餐用完后可充值购买额外数据或语音通行证。</div>
<!-- 3. 套餐用完后的资费 -->
<div style="background: #16a085; color: #fff; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">📞 套餐用完后的资费（中国与香港）</div>
<div class="tm-card">• 香港本地通话：<br />  ◦ 每月首 200 分钟优惠<br />  ◦ 21:00 – 08:59：HK$0.06/分钟<br />  ◦ 09:00 – 20:59：HK$0.12/分钟<br />  ◦ 超过 200 分钟后：HK$0.25/分钟<br />• 国际长途：<br />  ◦ 致中国：HK$0.99/分钟 + 本地 HK$0.25/分钟<br />  ◦ 致其他地区：按不同费率 + 本地 HK$0.25/分钟<br />• 短信：<br />  ◦ 香港本地短信：HK$0.3（网内）/ HK$0.7（网外）<br />  ◦ 国际短信至中国：HK$1.5/条；其他国家 HK$1.8/条<br />• 漫游短信：中国大陆、澳门、台湾：HK$3/条<br />• 数据：超出套餐后限速至 512kbps 或需购买额外通行证。</div>
<!-- 4. 使用说明 -->
<div style="background: #8e44ad; color: #fff; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">📱 使用说明</div>
<div class="tm-card">• 卡为未激活状态，用户需自行激活<br />• 有效期最长 365 天，自插卡之日起计算。<br />• 插卡即可使用短信接收功能。<br />• 其他功能需充值自费测试。</div>
<!-- 5. 注意事项 -->
<div style="background: #2980b9; color: #fff; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">📎 注意事项</div>
<div class="tm-card">• 超过有效期后号码自动失效，无法恢复<br />• 如需登记请使用护照或者通行证或者香港ID进行实名。</div>
<!-- 6. 免责声明 -->
<div style="background: #c0392b; color: #fff; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">⚠️ 免责声明</div>
<div class="tm-card">本文为整理版介绍，内容可能包含错误。实际套餐、资费与条款以 <strong>CSL官网公告</strong> 为准。</div>
</div>
              </div>',-1,0),
(36,7,'和记20gb带号','有效期365天',150.00,1,36,'链接查号码','/uploads/simcardhome/80c677fadf79aa686ef82ae93a534d0c.jpeg','<div class="row">
                <div style="border: 1px solid #ccc; border-radius: 12px; padding: 12px;">
<div style="background-color: #1976d2; color: #fff; text-shadow: 1px 1px 2px #000; border-radius: 6px; padding: 6px; margin-bottom: 10px;">📶 运营商介绍</div>
<p style="margin: 0 0 12px 0;">&ldquo;国际万能卡&rdquo;由 3HK（Three Hong Kong）或 SIM World 等授权渠道发售，依托香港 Three 网络，覆盖港澳及内地多地漫游。</p>
<div style="background-color: #388e3c; color: #fff; text-shadow: 1px 1px 2px #000; border-radius: 6px; padding: 6px; margin-bottom: 10px;">✨ 产品亮点</div>
<p style="margin: 0 0 12px 0;">&bull; 一卡四地用：中国，香港，澳门，台湾 通用；<br />&bull; 大中华地区漫游：20 GB 通用流量；<br />&bull; 2000 分钟香港本地通话；<br />&bull; 超长有效：395 天使用期；<br />&bull; 实体卡，更换设备更方便。</p>
<div style="background-color: #fbc02d; color: #fff; text-shadow: 1px 1px 2px #000; border-radius: 6px; padding: 6px; margin-bottom: 10px;">💳 卡内包含</div>
<p style="margin: 0 0 12px 0;">&bull; 面值：HK$238<br />&bull; 漫游流量：20 GB（大中华地区通用）<br />&bull; 香港本地通话：2000 分钟<br />&bull; 有效期：395 天，到期后可充值续期。（如有变更以运营商政策为准）</p>
<div style="background-color: #d32f2f; color: #fff; text-shadow: 1px 1px 2px #000; border-radius: 6px; padding: 6px; margin-bottom: 10px;">🔒 保号指南</div>
<p style="margin: 0 0 12px 0;">&bull; 如不开通任何套餐，最低仅需续费 HK$50 即可延长 365 天有效；<br />&bull; 建议在有效期届满前通过官方渠道充值，避免号码停机。</p>
<div style="background-color: #0288d1; color: #fff; text-shadow: 1px 1px 2px #000; border-radius: 6px; padding: 6px; margin-bottom: 10px;">🌐 中国内地漫游资费</div>
<p style="margin: 0 0 12px 0;">&bull; 漫游数据：中国内地使用套餐内数据，无需额外付费；<br />&bull; 漫游通话：接听 HK$ 0.9 / 分钟；拨打 HK$ 8&nbsp;/ 分钟；<br />&bull; 短信资费：接收免费，发送 HK$ 1.8 / 条；<br />&bull; 使用内地网络无需翻墙，数据直连香港 IP。<br />&bull; 续订365日 21GB 通用流量 仅需 HK$198。</p>
<div style="background-color: #7b1fa2; color: #fff; text-shadow: 1px 1px 2px #000; border-radius: 6px; padding: 6px; margin-bottom: 10px;">📝 实名登记要求</div>
<p style="margin: 0 0 12px 0;">&bull; 根据运营商政策要求，在香港及台湾以外地区使用的暂无需登记。（此信息可能因未及时更新存在滞后，如需及时信息请与运营商核对）；</p>
<div style="background-color: #388e3c; color: #fff; text-shadow: 1px 1px 2px #000; border-radius: 6px; padding: 6px; margin-bottom: 10px;">🔄 充值与自助服务</div>
<p style="margin: 0 0 12px 0;">&bull; 官方 App、官网及 USSD（*158#）自助充值；<br />&bull; 官方支持信用卡、支付宝 HK、WeChat Pay 等多种支付方式，也可联系本店代充；<br />&bull; App 内可一键续期、查余量与管理副号服务。</p>
<div style="background-color: #e53935; color: #fff; text-shadow: 1px 1px 2px #000; border-radius: 6px; padding: 6px; margin-bottom: 10px;">⚠️ 免责声明</div>
<p style="margin: 0 0 12px 0;">本信息仅供内部参考，实际资费与服务以官方最新公告及系统显示为准。</p>
<div style="background-color: #00897b; color: #fff; text-shadow: 1px 1px 2px #000; border-radius: 6px; padding: 6px;">📢 转载说明</div>
<p style="margin: 0;">本文内容仅限于内部交流，如需转载请注明出处：store.qiuye.fun.com</p>
</div>
              </div>',-1,0),
(37,7,'香港电信18g无号','',115.00,1,37,'最新日期发货','/uploads/simcardhome/dbbfb4c06dedb47a67cf792e32397236.jpeg','',-1,0),
(38,7,'香港电信30g无号','',150.00,1,38,'最新日期发货','/uploads/simcardhome/dbbfb4c06dedb47a67cf792e32397236.jpeg','',-1,0),
(39,7,'香港电信60g无号','',242.00,1,39,'编辑bill到+8521745678查询','/uploads/simcardhome/dbbfb4c06dedb47a67cf792e32397236.jpeg','',-1,0),
(40,7,'中港通25+5gb 带号','有效期365天',165.00,1,40,'联通电信双网络','','',-1,0),
(41,13,'CSLhemat黄','有效期90天',73.00,1,41,'*109#','/uploads/simcardhome/88f2d02df1b78088603c6f4348cdfc40.png','<div class="row">
                <div style="border-radius: 10px; padding: 16px; font-family: sans-serif; font-size: 14px; line-height: 1.6; color: #666666; border: 1px solid #ccc;">
<h2 style="background-color: #c62828; color: white; text-shadow: 1px 1px black; padding: 8px; border-radius: 5px; font-size: 16px;">📡 运营商介绍</h2>
<p>CSL（香港移动通讯有限公司）旗下 Hemat，面向用户提供香港本地及跨境服务的预付费通讯服务。</p>
<h2 style="background-color: #2e7d32; color: white; text-shadow: 1px 1px black; padding: 8px; border-radius: 5px; font-size: 16px;">✨ 产品亮点</h2>
<ul style="padding-left: 20px; margin: 6px 0;">
<li>套餐组合灵活，适合不同需求。</li>
<li>香港网络覆盖稳定，速度表现佳。</li>
</ul>
<h2 style="background-color: #1976d2; color: white; text-shadow: 1px 1px black; padding: 8px; border-radius: 5px; font-size: 16px;">💳 卡内包含</h2>
<p>激活后通常包含以下内容：</p>
<ul style="padding-left: 20px; margin: 6px 0;">
<li>有可能提供初始套餐，如香港本地 60 GB 数据 + 若干通话分钟（30 天）。</li>
<li>亦可能通过预存余额形式让用户自行充值套餐。</li>
<li>有效期一般为 90 天，续费或充值后可延长。</li>
</ul>
<h2 style="background-color: #f57c00; color: white; text-shadow: 1px 1px black; padding: 8px; border-radius: 5px; font-size: 16px;">🛡 在中国使用最低成本保号方法</h2>
<ul style="padding-left: 20px; margin: 6px 0;">
<li>在中国无法连接香港网络，必须关闭漫游 / 数据功能。</li>
<li>保留少量余额并定期充值或续费以维持账号活跃。</li>
<li>中国使用通信建议采用本地卡或 Wi-Fi，Hemat 卡暂作保号用途。</li>
</ul>
<h2 style="background-color: #d32f2f; color: white; text-shadow: 1px 1px black; padding: 8px; border-radius: 5px; font-size: 16px;">🌍 漫游资费说明</h2>
<ul style="padding-left: 20px; margin: 6px 0;">
<li><strong>短信：</strong><br />接收短信通常免费；从中国发送至香港 SMS 按国际 / 漫游短信资费计费；其它国家短信按国际短信费率。</li>
<li><strong>流量：</strong><br />在香港使用套餐内数据；在中国若开通漫游 / 漫游包可用，否则按高费率漫游数据计费。</li>
<li><strong>通话：</strong><br />在中国拨打香港号码：按国际 / 漫游话费计费；在中国接听香港来电：可能产生接听费；在香港本地通话包含在套餐通话额度内。</li>
</ul>
<h2 style="background-color: #6d4c41; color: white; text-shadow: 1px 1px black; padding: 8px; border-radius: 5px; font-size: 16px;">📝 实名登记要求</h2>
<p>有效期内使用收短信服务暂时无需登记，如需激活其他功能 Hemat 预付卡需提供合法身份证明进行实名注册，如香港身份证 / 护照，注册后才能享用通话与数据服务。</p>
<h2 style="background-color: #00796b; color: white; text-shadow: 1px 1px black; padding: 8px; border-radius: 5px; font-size: 16px;">🔧 充值与自助服务</h2>
<ul style="padding-left: 20px; margin: 6px 0;">
<li>可通过 Hemat / CSL 官方 App、官网或授权门店充值或续费套餐。</li>
<li>支持充值券 / 电子充值码方式补充余额与延长有效期。</li>
<li>App 或用户中心可查余额、剩余数据 / 通话 / 短信使用情况与有效期。</li>
</ul>
<h2 style="background-color: #455a64; color: white; text-shadow: 1px 1px black; padding: 8px; border-radius: 5px; font-size: 16px;">⚠ 免责声明与转载说明</h2>
<p>以上内容为 Hemat 预付卡简介，仅供参考。实际套餐、资费与政策应以 Hemat / CSL 官方为准。未经授权请勿转载。</p>
</div>
              </div>',-1,0),
(42,13,'CSLhemat蓝','有效期90天',73.00,1,42,'*109#','/uploads/simcardhome/88f2d02df1b78088603c6f4348cdfc40.png','<div class="row">
                <div style="border-radius: 10px; padding: 16px; font-family: sans-serif; font-size: 14px; line-height: 1.6; color: #666666; border: 1px solid #ccc;">
<h2 style="background-color: #c62828; color: white; text-shadow: 1px 1px black; padding: 8px; border-radius: 5px; font-size: 16px;">📡 运营商介绍</h2>
<p>CSL（香港移动通讯有限公司）旗下 Hemat，面向用户提供香港本地及跨境服务的预付费通讯服务。</p>
<h2 style="background-color: #2e7d32; color: white; text-shadow: 1px 1px black; padding: 8px; border-radius: 5px; font-size: 16px;">✨ 产品亮点</h2>
<ul style="padding-left: 20px; margin: 6px 0;">
<li>套餐组合灵活，适合不同需求。</li>
<li>香港网络覆盖稳定，速度表现佳。</li>
</ul>
<h2 style="background-color: #1976d2; color: white; text-shadow: 1px 1px black; padding: 8px; border-radius: 5px; font-size: 16px;">💳 卡内包含</h2>
<p>激活后通常包含以下内容：</p>
<ul style="padding-left: 20px; margin: 6px 0;">
<li>有可能提供初始套餐，如香港本地 60 GB 数据 + 若干通话分钟（30 天）。</li>
<li>亦可能通过预存余额形式让用户自行充值套餐。</li>
<li>有效期一般为 90 天，续费或充值后可延长。</li>
</ul>
<h2 style="background-color: #f57c00; color: white; text-shadow: 1px 1px black; padding: 8px; border-radius: 5px; font-size: 16px;">🛡 在中国使用最低成本保号方法</h2>
<ul style="padding-left: 20px; margin: 6px 0;">
<li>在中国无法连接香港网络，必须关闭漫游 / 数据功能。</li>
<li>保留少量余额并定期充值或续费以维持账号活跃。</li>
<li>中国使用通信建议采用本地卡或 Wi-Fi，Hemat 卡暂作保号用途。</li>
</ul>
<h2 style="background-color: #d32f2f; color: white; text-shadow: 1px 1px black; padding: 8px; border-radius: 5px; font-size: 16px;">🌍 漫游资费说明</h2>
<ul style="padding-left: 20px; margin: 6px 0;">
<li><strong>短信：</strong><br />接收短信通常免费；从中国发送至香港 SMS 按国际 / 漫游短信资费计费；其它国家短信按国际短信费率。</li>
<li><strong>流量：</strong><br />在香港使用套餐内数据；在中国若开通漫游 / 漫游包可用，否则按高费率漫游数据计费。</li>
<li><strong>通话：</strong><br />在中国拨打香港号码：按国际 / 漫游话费计费；在中国接听香港来电：可能产生接听费；在香港本地通话包含在套餐通话额度内。</li>
</ul>
<h2 style="background-color: #6d4c41; color: white; text-shadow: 1px 1px black; padding: 8px; border-radius: 5px; font-size: 16px;">📝 实名登记要求</h2>
<p>有效期内使用收短信服务暂时无需登记，如需激活其他功能 Hemat 预付卡需提供合法身份证明进行实名注册，如香港身份证 / 护照，注册后才能享用通话与数据服务。</p>
<h2 style="background-color: #00796b; color: white; text-shadow: 1px 1px black; padding: 8px; border-radius: 5px; font-size: 16px;">🔧 充值与自助服务</h2>
<ul style="padding-left: 20px; margin: 6px 0;">
<li>可通过 Hemat / CSL 官方 App、官网或授权门店充值或续费套餐。</li>
<li>支持充值券 / 电子充值码方式补充余额与延长有效期。</li>
<li>App 或用户中心可查余额、剩余数据 / 通话 / 短信使用情况与有效期。</li>
</ul>
<h2 style="background-color: #455a64; color: white; text-shadow: 1px 1px black; padding: 8px; border-radius: 5px; font-size: 16px;">⚠ 免责声明与转载说明</h2>
<p>以上内容为 Hemat 预付卡简介，仅供参考。实际套餐、资费与政策应以 Hemat / CSL 官方为准。未经授权请勿转载。</p>
</div>
              </div>',-1,0),
(43,13,'Abc','有效期180天',75.00,1,43,'1221#','/uploads/simcardhome/ce657fbef4560d60ffa9350e0f214240.jpeg','<div class="row">
                <div style="border: 1px solid #ccc; border-radius: 12px; padding: 12px; font-family: Arial, sans-serif;">
<div style="background-color: #1976d2; color: #fff; text-shadow: 1px 1px 2px #000; border-radius: 6px; padding: 6px; margin-bottom: 10px;">📶 运营商介绍</div>
<p style="margin: 0 0 12px 0;">abc Mobile 是香港移动通讯有限公司（csl）旗下的预付费品牌，提供覆盖香港、中国内地、澳门和台湾的通信服务，支持语音、短信和数据功能，适合跨境用户使用。</p>
<div style="background-color: #388e3c; color: #fff; text-shadow: 1px 1px 2px #000; border-radius: 6px; padding: 6px; margin-bottom: 10px;">✨ 产品亮点</div>
<p style="margin: 0 0 12px 0;">• 支持中港澳台漫游数据服务；<br />• 提供多种数据套餐选择，灵活实用；<br />• 可通过多种方式充值，操作便捷；<br />• 支持csl Wi-Fi和VoLTE服务。</p>
<div style="background-color: #fbc02d; color: #fff; text-shadow: 1px 1px 2px #000; border-radius: 6px; padding: 6px; margin-bottom: 10px;">💳 卡内包含</div>
<p style="margin: 0 0 12px 0;">• 初始可用金额：48港币；<br />• 套餐：开卡后享受30日香港本地数据服务（2GB后限速至128kbps）；<br />• 有效期：激活后90天，充值可延长有效期。</p>
<div style="background-color: #d32f2f; color: #fff; text-shadow: 1px 1px 2px #000; border-radius: 6px; padding: 6px; margin-bottom: 10px;">🔒 中国保号说明</div>
<p style="margin: 0 0 12px 0;">90后天充值（需实名） HK$50 可延长180天。</p>
<div style="background-color: #0288d1; color: #fff; text-shadow: 1px 1px 2px #000; border-radius: 6px; padding: 6px; margin-bottom: 10px;">🌐 中国/香港漫游资费</div>
<p style="margin: 0 0 12px 0;"><strong>流量资费</strong><br />• 中国内地、澳门、台湾漫游数据：$68港币/1GB，有效期365天；<br />• 香港本地数据：$28港币/2GB/1日，$38港币/任用数据30日（28GB后限速至512kbps）。<br /><strong>通话资费</strong><br />• 香港本地通话：每月首200分钟，21:00–08:59时段$0.06/分钟，09:00–20:59时段$0.12/分钟，超出后$0.25/分钟；<br />• 拨打中国大陆：$0.99/分钟 + 本地$0.25/分钟；<br />• 中国内地接听电话：深圳$8/分钟，广东$9/分钟，其他城市$14/分钟；<br />• 中国内地拨打电话：香港$8/分钟，大陆$6/分钟，其他国家$19/分钟。<br /><strong>短信资费</strong><br />• 香港本地短信：网内$0.3/条，网外$0.7/条；<br />• 发送至中国大陆：$1.5/条；<br />• 发送至其他国家：$1.8/条；<br />• 漫游短信：$3/条；<br />• 接收短信：免费。</p>
<div style="background-color: #7b1fa2; color: #fff; text-shadow: 1px 1px 2px #000; border-radius: 6px; padding: 6px; margin-bottom: 10px;">📝 实名登记要求</div>
<p style="margin: 0 0 12px 0;"><strong>90天有效期内仅接收短信无需实名</strong>；<br />根据香港法规，购买和激活SIM卡需进行实名登记。用户需提供有效身份证件（如护照或港澳通行证），通过csl官方应用程序或网站完成注册流程后即可使用。</p>
<div style="background-color: #388e3c; color: #fff; text-shadow: 1px 1px 2px #000; border-radius: 6px; padding: 6px; margin-bottom: 10px;">🔄 充值及自助服务</div>
<p style="margin: 0 0 12px 0;">• 可通过csl官网、便利店或指定渠道购买充值券；<br />• 使用csl官方应用程序查询余额、购买套餐和管理账户；<br />• 支持多种支付方式，包括信用卡和电子支付；<br />• 查询余额：拨打 *122*1#；<br />• 查询已选用服务：拨打 *122*2#。</p>
<div style="background-color: #e53935; color: #fff; text-shadow: 1px 1px 2px #000; border-radius: 6px; padding: 6px; margin-bottom: 10px;">⚠️ 免责声明</div>
<p style="margin: 0 0 12px 0;">本信息仅供参考，实际资费和服务条款可能会有所变动，具体请以csl官方网站公布为准。</p>
<div style="background-color: #00897b; color: #fff; text-shadow: 1px 1px 2px #000; border-radius: 6px; padding: 6px;">📢 转载说明</div>
<p style="margin: 0;">本文内容仅限于内部交流，如需转载请注明出处：store.qiuye.fun.com。</p>
</div>
              </div>',-1,0),
(44,13,'Your','有效期90天',77.00,1,44,'##121#','/uploads/simcardhome/51db085bbb36c039b01e973953bf2a9b.jpeg','<div class="row">\\n                <p><img style="display: block; margin-left: auto; margin-right: auto;" src="https://www.hkcsl.com/u/cms/pccw/upload/12701/YM-local-new--tc-20251229.jpg" alt="" /></p>',-1,0),
(45,13,'Your','有效期1年（365天）',82.00,1,45,'','/uploads/simcardhome/51db085bbb36c039b01e973953bf2a9b.jpeg','<div class="row">\\n                <p><img style="display: block; margin-left: auto; margin-right: auto;" src="https://www.hkcsl.com/u/cms/pccw/upload/12701/YM-local-new--tc-20251229.jpg" alt="" /></p>',-1,0),
(46,13,'数码通','有效期180天',75.00,1,46,'111359#','','',-1,0),
(47,13,'数码通红色','有效期1年（365天）',90.00,1,47,'余额带48话费','','',-1,0),
(48,13,'和记3g注册','有效期180天',71.00,1,48,'链接查号码','/uploads/simcardhome/80c677fadf79aa686ef82ae93a534d0c.jpeg','<div class="row">
                <div style="border: 1px solid #ccc; border-radius: 12px; padding: 12px;">
<div style="background-color: #1976d2; color: #fff; text-shadow: 1px 1px 2px #000; border-radius: 6px; padding: 6px; margin-bottom: 10px;">📶 运营商介绍</div>
<p style="margin: 0 0 12px 0;">&ldquo;国际万能卡&rdquo;由 3HK（Three Hong Kong）或 SIM World 等授权渠道发售，依托香港 Three 网络，覆盖港澳及内地多地漫游。</p>
<div style="background-color: #388e3c; color: #fff; text-shadow: 1px 1px 2px #000; border-radius: 6px; padding: 6px; margin-bottom: 10px;">✨ 产品亮点</div>
<p style="margin: 0 0 12px 0;">&bull; 一卡四地用：中国，香港，澳门，台湾 通用；<br />&bull; 大中华地区漫游：20 GB 通用流量；<br />&bull; 2000 分钟香港本地通话；<br />&bull; 超长有效：395 天使用期；<br />&bull; 实体卡，更换设备更方便。</p>
<div style="background-color: #fbc02d; color: #fff; text-shadow: 1px 1px 2px #000; border-radius: 6px; padding: 6px; margin-bottom: 10px;">💳 卡内包含</div>
<p style="margin: 0 0 12px 0;">&bull; 面值：HK$238<br />&bull; 漫游流量：20 GB（大中华地区通用）<br />&bull; 香港本地通话：2000 分钟<br />&bull; 有效期：395 天，到期后可充值续期。（如有变更以运营商政策为准）</p>
<div style="background-color: #d32f2f; color: #fff; text-shadow: 1px 1px 2px #000; border-radius: 6px; padding: 6px; margin-bottom: 10px;">🔒 保号指南</div>
<p style="margin: 0 0 12px 0;">&bull; 如不开通任何套餐，最低仅需续费 HK$50 即可延长 365 天有效；<br />&bull; 建议在有效期届满前通过官方渠道充值，避免号码停机。</p>
<div style="background-color: #0288d1; color: #fff; text-shadow: 1px 1px 2px #000; border-radius: 6px; padding: 6px; margin-bottom: 10px;">🌐 中国内地漫游资费</div>
<p style="margin: 0 0 12px 0;">&bull; 漫游数据：中国内地使用套餐内数据，无需额外付费；<br />&bull; 漫游通话：接听 HK$ 0.9 / 分钟；拨打 HK$ 8&nbsp;/ 分钟；<br />&bull; 短信资费：接收免费，发送 HK$ 1.8 / 条；<br />&bull; 使用内地网络无需翻墙，数据直连香港 IP。<br />&bull; 续订365日 21GB 通用流量 仅需 HK$198。</p>
<div style="background-color: #7b1fa2; color: #fff; text-shadow: 1px 1px 2px #000; border-radius: 6px; padding: 6px; margin-bottom: 10px;">📝 实名登记要求</div>
<p style="margin: 0 0 12px 0;">&bull; 根据运营商政策要求，在香港及台湾以外地区使用的暂无需登记。（此信息可能因未及时更新存在滞后，如需及时信息请与运营商核对）；</p>
<div style="background-color: #388e3c; color: #fff; text-shadow: 1px 1px 2px #000; border-radius: 6px; padding: 6px; margin-bottom: 10px;">🔄 充值与自助服务</div>
<p style="margin: 0 0 12px 0;">&bull; 官方 App、官网及 USSD（*158#）自助充值；<br />&bull; 官方支持信用卡、支付宝 HK、WeChat Pay 等多种支付方式，也可联系本店代充；<br />&bull; App 内可一键续期、查余量与管理副号服务。</p>
<div style="background-color: #e53935; color: #fff; text-shadow: 1px 1px 2px #000; border-radius: 6px; padding: 6px; margin-bottom: 10px;">⚠️ 免责声明</div>
<p style="margin: 0 0 12px 0;">本信息仅供内部参考，实际资费与服务以官方最新公告及系统显示为准。</p>
<div style="background-color: #00897b; color: #fff; text-shadow: 1px 1px 2px #000; border-radius: 6px; padding: 6px;">📢 转载说明</div>
<p style="margin: 0;">本文内容仅限于内部交流，如需转载请注明出处：store.qiuye.fun.com</p>
</div>
              </div>',-1,0),
(49,13,'和记猴子','有效期6个月',70.00,1,49,'##107#','/uploads/simcardhome/80c677fadf79aa686ef82ae93a534d0c.jpeg','<div class="row">
                <div style="border: 1px solid #ccc; border-radius: 12px; padding: 12px;">
<div style="background-color: #1976d2; color: #fff; text-shadow: 1px 1px 2px #000; border-radius: 6px; padding: 6px; margin-bottom: 10px;">📶 运营商介绍</div>
<p style="margin: 0 0 12px 0;">&ldquo;国际万能卡&rdquo;由 3HK（Three Hong Kong）或 SIM World 等授权渠道发售，依托香港 Three 网络，覆盖港澳及内地多地漫游。</p>
<div style="background-color: #388e3c; color: #fff; text-shadow: 1px 1px 2px #000; border-radius: 6px; padding: 6px; margin-bottom: 10px;">✨ 产品亮点</div>
<p style="margin: 0 0 12px 0;">&bull; 一卡四地用：中国，香港，澳门，台湾 通用；<br />&bull; 大中华地区漫游：20 GB 通用流量；<br />&bull; 2000 分钟香港本地通话；<br />&bull; 超长有效：395 天使用期；<br />&bull; 实体卡，更换设备更方便。</p>
<div style="background-color: #fbc02d; color: #fff; text-shadow: 1px 1px 2px #000; border-radius: 6px; padding: 6px; margin-bottom: 10px;">💳 卡内包含</div>
<p style="margin: 0 0 12px 0;">&bull; 面值：HK$238<br />&bull; 漫游流量：20 GB（大中华地区通用）<br />&bull; 香港本地通话：2000 分钟<br />&bull; 有效期：395 天，到期后可充值续期。（如有变更以运营商政策为准）</p>
<div style="background-color: #d32f2f; color: #fff; text-shadow: 1px 1px 2px #000; border-radius: 6px; padding: 6px; margin-bottom: 10px;">🔒 保号指南</div>
<p style="margin: 0 0 12px 0;">&bull; 如不开通任何套餐，最低仅需续费 HK$50 即可延长 365 天有效；<br />&bull; 建议在有效期届满前通过官方渠道充值，避免号码停机。</p>
<div style="background-color: #0288d1; color: #fff; text-shadow: 1px 1px 2px #000; border-radius: 6px; padding: 6px; margin-bottom: 10px;">🌐 中国内地漫游资费</div>
<p style="margin: 0 0 12px 0;">&bull; 漫游数据：中国内地使用套餐内数据，无需额外付费；<br />&bull; 漫游通话：接听 HK$ 0.9 / 分钟；拨打 HK$ 8&nbsp;/ 分钟；<br />&bull; 短信资费：接收免费，发送 HK$ 1.8 / 条；<br />&bull; 使用内地网络无需翻墙，数据直连香港 IP。<br />&bull; 续订365日 21GB 通用流量 仅需 HK$198。</p>
<div style="background-color: #7b1fa2; color: #fff; text-shadow: 1px 1px 2px #000; border-radius: 6px; padding: 6px; margin-bottom: 10px;">📝 实名登记要求</div>
<p style="margin: 0 0 12px 0;">&bull; 根据运营商政策要求，在香港及台湾以外地区使用的暂无需登记。（此信息可能因未及时更新存在滞后，如需及时信息请与运营商核对）；</p>
<div style="background-color: #388e3c; color: #fff; text-shadow: 1px 1px 2px #000; border-radius: 6px; padding: 6px; margin-bottom: 10px;">🔄 充值与自助服务</div>
<p style="margin: 0 0 12px 0;">&bull; 官方 App、官网及 USSD（*158#）自助充值；<br />&bull; 官方支持信用卡、支付宝 HK、WeChat Pay 等多种支付方式，也可联系本店代充；<br />&bull; App 内可一键续期、查余量与管理副号服务。</p>
<div style="background-color: #e53935; color: #fff; text-shadow: 1px 1px 2px #000; border-radius: 6px; padding: 6px; margin-bottom: 10px;">⚠️ 免责声明</div>
<p style="margin: 0 0 12px 0;">本信息仅供内部参考，实际资费与服务以官方最新公告及系统显示为准。</p>
<div style="background-color: #00897b; color: #fff; text-shadow: 1px 1px 2px #000; border-radius: 6px; padding: 6px;">📢 转载说明</div>
<p style="margin: 0;">本文内容仅限于内部交流，如需转载请注明出处：store.qiuye.fun.com</p>
</div>
              </div>',-1,0),
(50,15,'英国移动CMLink38gb','有效期1年（365天）',225.00,1,50,'发CHECK到10086查询本机号码）已激活','/uploads/simcardhome/8bb57952a20e9232a813cf0260cd35b4.jpeg','',-1,0),
(51,15,'英国移动CMLink48gb','有效期1年（365天）',255.00,1,51,'发CHECK到10086查询本机号码）已激活','/uploads/simcardhome/8bb57952a20e9232a813cf0260cd35b4.jpeg','',-1,0),
(52,15,'英国移动CMLink60gb','有效期1年（365天）',280.00,1,52,'发CHECK到10086查询本机号码）已激活','/uploads/simcardhome/8bb57952a20e9232a813cf0260cd35b4.jpeg','',-1,0),
(53,15,'英国电信CTExcel 15gb','有效期1年（365天）',195.00,1,53,'套餐查询BAL 发送到 888）已激活','/uploads/simcardhome/e90509a147a8b77f658bf25c0bb33627.jpeg','<div class="row">
                <p><img style="display: block; margin-left: auto; margin-right: auto;" src="https://www.ctexcel.com/uk/assets/C7Zlsjsi.png" alt="" width="1200" height="313" /></p>
<div style="border: 2px solid #666; border-radius: 16px; padding: 20px; font-family: \'Microsoft YaHei\',sans-serif; background: #; width: 100%; box-sizing: border-box; margin: 0;"><!-- 1. 产品介绍 -->
<div style="background: #2c3e50; color: #fff; padding: 10px 14px; border-radius: 8px; margin-bottom: 12px; font-weight: bold;">📡 产品介绍 &mdash; 英国中国电信 CTExcel 预付卡（中国大陆流量包）</div>
<div style="padding: 10px; line-height: 1.6;"><strong>CTExcel 英国已回国半年卡</strong> 提供专属的中国大陆流量套餐，适合在英国长期居住、学习或商务往来的用户。</div>
<div style="padding: 10px; line-height: 1.6;">该套餐可直接访问 WhatsApp、Outlook、ChatGPT 等常用应用，无需额外设置，确保通信与工作学习的便利。</div>
<!-- 2. 套餐详情 -->
<div style="background: #34495e; color: #fff; padding: 10px 14px; border-radius: 8px; margin: 16px 0 12px; font-weight: bold;">✨ 套餐详情</div>
<div style="padding: 10px; line-height: 1.6;">&bull; 套餐内容：<strong>50GB 中国大陆流量 + 英国号码</strong><br />&bull; 套餐价格：&pound;40.00 / 180 天 <span style="color: #e03e2d;">（因已激活所以可能会低于此有效期）</span><br />&bull; 有效期：最长 半<strong>&nbsp;年</strong><br />&bull; 支持应用：WhatsApp、Outlook、ChatGPT 等，无需额外设置即可使用。</div>
<!-- 3. 套餐外中国漫游费用 -->
<div style="background: #276CF5; color: #fff; padding: 10px 14px; border-radius: 8px; margin: 16px 0 12px; font-weight: bold;">🧾套餐外中国漫游费用</div>
<div style="padding: 10px; line-height: 1.6;">&bull; 拨打：&pound; 0.20 / 分钟，接听：&pound; 0.05 / 分钟<br />&bull; 发送短信：&pound; 0.1 / 条，接收短信：免费<br />&bull; 套餐外流量：&pound; 0.005 / MB</div>
<!-- 3. 优点 -->
<div style="background: #7f8c8d; color: #fff; padding: 10px 14px; border-radius: 8px; margin: 16px 0 12px; font-weight: bold;">💳 优点</div>
<div style="padding: 10px; line-height: 1.6;">&bull; 长效套餐，有效期最长 180 天；<br />&bull; 价格合理，适合长期使用；<br />&bull; 无需复杂配置，开卡即用；<br />&bull; 支持常用国际与国内应用，通信无障碍。</div>
<!-- 4. 使用说明 -->
<div style="background: #16a085; color: #fff; padding: 10px 14px; border-radius: 8px; margin: 16px 0 12px; font-weight: bold;">🔒 使用说明</div>
<div style="padding: 10px; line-height: 1.6;">&bull; 插入 CTExcel SIM 卡后即可使用；<br />&bull; 确保设备支持并开启数据服务；<br />&bull; 套餐有效期为 180 天 <span style="color: #e03e2d;">（因已激活所以可能会低于此有效期）</span>，到期需续费；<br />&bull; 未续费将导致服务中断，需重新充值激活。</div>
<!-- 5. 注意事项 -->
<div style="background: #8e44ad; color: #fff; padding: 10px 14px; border-radius: 8px; margin: 16px 0 12px; font-weight: bold;">📎 注意事项</div>
<div style="padding: 10px; line-height: 1.6;"><strong><span style="color: #e03e2d;">&bull; 已激活，剩余有效期可能在 170～180 天左右甚至更少；</span></strong><br />&bull; 中国大陆流量包需在有效期内使用，过期失效；<br />&bull; 建议用户在到期前 7 天完成续费。</div>
<!-- 6. 免责声明 -->
<div style="background: #c0392b; color: #fff; padding: 10px 14px; border-radius: 8px; margin: 16px 0 12px; font-weight: bold;">⚠️ 免责声明</div>
<div style="padding: 10px; line-height: 1.6;">本店为第三方，以上内容仅供参考，如需准确无误信息建议咨询运营商客服核实。<br />境外卡可能会受双边地区政策影响，运营商保留随时更改使用权益而不做另行通知。</div>
<!-- 7. 转载声明 -->
<div style="background: #7f8c8d; color: #fff; padding: 10px 14px; border-radius: 8px; margin: 16px 0 12px; font-weight: bold;">📄 转载声明</div>
<div style="padding: 10px; line-height: 1.6;">本文内容源自 SIM 卡之家，可能包含未知的错误，转载请注明出处。</div>
</div>
              </div>',-1,0),
(54,15,'英国电信CTExcel 50gb','有效期1年（365天）',295.00,1,54,'套餐查询BAL 发送到 888）已激活','/uploads/simcardhome/e90509a147a8b77f658bf25c0bb33627.jpeg','<div class="row">
                <p><img style="display: block; margin-left: auto; margin-right: auto;" src="https://www.ctexcel.com/uk/assets/C7Zlsjsi.png" alt="" width="1200" height="313" /></p>
<div style="border: 2px solid #666; border-radius: 16px; padding: 20px; font-family: \'Microsoft YaHei\',sans-serif; background: #; width: 100%; box-sizing: border-box; margin: 0;"><!-- 1. 产品介绍 -->
<div style="background: #2c3e50; color: #fff; padding: 10px 14px; border-radius: 8px; margin-bottom: 12px; font-weight: bold;">📡 产品介绍 &mdash; 英国中国电信 CTExcel 预付卡（中国大陆流量包）</div>
<div style="padding: 10px; line-height: 1.6;"><strong>CTExcel 英国已回国半年卡</strong> 提供专属的中国大陆流量套餐，适合在英国长期居住、学习或商务往来的用户。</div>
<div style="padding: 10px; line-height: 1.6;">该套餐可直接访问 WhatsApp、Outlook、ChatGPT 等常用应用，无需额外设置，确保通信与工作学习的便利。</div>
<!-- 2. 套餐详情 -->
<div style="background: #34495e; color: #fff; padding: 10px 14px; border-radius: 8px; margin: 16px 0 12px; font-weight: bold;">✨ 套餐详情</div>
<div style="padding: 10px; line-height: 1.6;">&bull; 套餐内容：<strong>50GB 中国大陆流量 + 英国号码</strong><br />&bull; 套餐价格：&pound;40.00 / 180 天 <span style="color: #e03e2d;">（因已激活所以可能会低于此有效期）</span><br />&bull; 有效期：最长 半<strong>&nbsp;年</strong><br />&bull; 支持应用：WhatsApp、Outlook、ChatGPT 等，无需额外设置即可使用。</div>
<!-- 3. 套餐外中国漫游费用 -->
<div style="background: #276CF5; color: #fff; padding: 10px 14px; border-radius: 8px; margin: 16px 0 12px; font-weight: bold;">🧾套餐外中国漫游费用</div>
<div style="padding: 10px; line-height: 1.6;">&bull; 拨打：&pound; 0.20 / 分钟，接听：&pound; 0.05 / 分钟<br />&bull; 发送短信：&pound; 0.1 / 条，接收短信：免费<br />&bull; 套餐外流量：&pound; 0.005 / MB</div>
<!-- 3. 优点 -->
<div style="background: #7f8c8d; color: #fff; padding: 10px 14px; border-radius: 8px; margin: 16px 0 12px; font-weight: bold;">💳 优点</div>
<div style="padding: 10px; line-height: 1.6;">&bull; 长效套餐，有效期最长 180 天；<br />&bull; 价格合理，适合长期使用；<br />&bull; 无需复杂配置，开卡即用；<br />&bull; 支持常用国际与国内应用，通信无障碍。</div>
<!-- 4. 使用说明 -->
<div style="background: #16a085; color: #fff; padding: 10px 14px; border-radius: 8px; margin: 16px 0 12px; font-weight: bold;">🔒 使用说明</div>
<div style="padding: 10px; line-height: 1.6;">&bull; 插入 CTExcel SIM 卡后即可使用；<br />&bull; 确保设备支持并开启数据服务；<br />&bull; 套餐有效期为 180 天 <span style="color: #e03e2d;">（因已激活所以可能会低于此有效期）</span>，到期需续费；<br />&bull; 未续费将导致服务中断，需重新充值激活。</div>
<!-- 5. 注意事项 -->
<div style="background: #8e44ad; color: #fff; padding: 10px 14px; border-radius: 8px; margin: 16px 0 12px; font-weight: bold;">📎 注意事项</div>
<div style="padding: 10px; line-height: 1.6;"><strong><span style="color: #e03e2d;">&bull; 已激活，剩余有效期可能在 170～180 天左右甚至更少；</span></strong><br />&bull; 中国大陆流量包需在有效期内使用，过期失效；<br />&bull; 建议用户在到期前 7 天完成续费。</div>
<!-- 6. 免责声明 -->
<div style="background: #c0392b; color: #fff; padding: 10px 14px; border-radius: 8px; margin: 16px 0 12px; font-weight: bold;">⚠️ 免责声明</div>
<div style="padding: 10px; line-height: 1.6;">本店为第三方，以上内容仅供参考，如需准确无误信息建议咨询运营商客服核实。<br />境外卡可能会受双边地区政策影响，运营商保留随时更改使用权益而不做另行通知。</div>
<!-- 7. 转载声明 -->
<div style="background: #7f8c8d; color: #fff; padding: 10px 14px; border-radius: 8px; margin: 16px 0 12px; font-weight: bold;">📄 转载声明</div>
<div style="padding: 10px; line-height: 1.6;">本文内容源自 SIM 卡之家，可能包含未知的错误，转载请注明出处。</div>
</div>
              </div>',-1,0),
(55,15,'英国电信CTExcel 30gb','有效期180天',205.00,1,55,'套餐查询BAL 发送到 888）已激活','/uploads/simcardhome/e90509a147a8b77f658bf25c0bb33627.jpeg','<div class="row">
                <p><img style="display: block; margin-left: auto; margin-right: auto;" src="https://www.ctexcel.com/uk/assets/C7Zlsjsi.png" alt="" width="1200" height="313" /></p>
<div style="border: 2px solid #666; border-radius: 16px; padding: 20px; font-family: \'Microsoft YaHei\',sans-serif; background: #; width: 100%; box-sizing: border-box; margin: 0;"><!-- 1. 产品介绍 -->
<div style="background: #2c3e50; color: #fff; padding: 10px 14px; border-radius: 8px; margin-bottom: 12px; font-weight: bold;">📡 产品介绍 &mdash; 英国中国电信 CTExcel 预付卡（中国大陆流量包）</div>
<div style="padding: 10px; line-height: 1.6;"><strong>CTExcel 英国已回国半年卡</strong> 提供专属的中国大陆流量套餐，适合在英国长期居住、学习或商务往来的用户。</div>
<div style="padding: 10px; line-height: 1.6;">该套餐可直接访问 WhatsApp、Outlook、ChatGPT 等常用应用，无需额外设置，确保通信与工作学习的便利。</div>
<!-- 2. 套餐详情 -->
<div style="background: #34495e; color: #fff; padding: 10px 14px; border-radius: 8px; margin: 16px 0 12px; font-weight: bold;">✨ 套餐详情</div>
<div style="padding: 10px; line-height: 1.6;">&bull; 套餐内容：<strong>50GB 中国大陆流量 + 英国号码</strong><br />&bull; 套餐价格：&pound;40.00 / 180 天 <span style="color: #e03e2d;">（因已激活所以可能会低于此有效期）</span><br />&bull; 有效期：最长 半<strong>&nbsp;年</strong><br />&bull; 支持应用：WhatsApp、Outlook、ChatGPT 等，无需额外设置即可使用。</div>
<!-- 3. 套餐外中国漫游费用 -->
<div style="background: #276CF5; color: #fff; padding: 10px 14px; border-radius: 8px; margin: 16px 0 12px; font-weight: bold;">🧾套餐外中国漫游费用</div>
<div style="padding: 10px; line-height: 1.6;">&bull; 拨打：&pound; 0.20 / 分钟，接听：&pound; 0.05 / 分钟<br />&bull; 发送短信：&pound; 0.1 / 条，接收短信：免费<br />&bull; 套餐外流量：&pound; 0.005 / MB</div>
<!-- 3. 优点 -->
<div style="background: #7f8c8d; color: #fff; padding: 10px 14px; border-radius: 8px; margin: 16px 0 12px; font-weight: bold;">💳 优点</div>
<div style="padding: 10px; line-height: 1.6;">&bull; 长效套餐，有效期最长 180 天；<br />&bull; 价格合理，适合长期使用；<br />&bull; 无需复杂配置，开卡即用；<br />&bull; 支持常用国际与国内应用，通信无障碍。</div>
<!-- 4. 使用说明 -->
<div style="background: #16a085; color: #fff; padding: 10px 14px; border-radius: 8px; margin: 16px 0 12px; font-weight: bold;">🔒 使用说明</div>
<div style="padding: 10px; line-height: 1.6;">&bull; 插入 CTExcel SIM 卡后即可使用；<br />&bull; 确保设备支持并开启数据服务；<br />&bull; 套餐有效期为 180 天 <span style="color: #e03e2d;">（因已激活所以可能会低于此有效期）</span>，到期需续费；<br />&bull; 未续费将导致服务中断，需重新充值激活。</div>
<!-- 5. 注意事项 -->
<div style="background: #8e44ad; color: #fff; padding: 10px 14px; border-radius: 8px; margin: 16px 0 12px; font-weight: bold;">📎 注意事项</div>
<div style="padding: 10px; line-height: 1.6;"><strong><span style="color: #e03e2d;">&bull; 已激活，剩余有效期可能在 170～180 天左右甚至更少；</span></strong><br />&bull; 中国大陆流量包需在有效期内使用，过期失效；<br />&bull; 建议用户在到期前 7 天完成续费。</div>
<!-- 6. 免责声明 -->
<div style="background: #c0392b; color: #fff; padding: 10px 14px; border-radius: 8px; margin: 16px 0 12px; font-weight: bold;">⚠️ 免责声明</div>
<div style="padding: 10px; line-height: 1.6;">本店为第三方，以上内容仅供参考，如需准确无误信息建议咨询运营商客服核实。<br />境外卡可能会受双边地区政策影响，运营商保留随时更改使用权益而不做另行通知。</div>
<!-- 7. 转载声明 -->
<div style="background: #7f8c8d; color: #fff; padding: 10px 14px; border-radius: 8px; margin: 16px 0 12px; font-weight: bold;">📄 转载声明</div>
<div style="padding: 10px; line-height: 1.6;">本文内容源自 SIM 卡之家，可能包含未知的错误，转载请注明出处。</div>
</div>
              </div>',-1,0),
(56,15,'英国电信CTExcel 50gb','有效期180天',255.00,1,56,'套餐查询BAL 发送到 888）已激活','/uploads/simcardhome/e90509a147a8b77f658bf25c0bb33627.jpeg','<div class="row">
                <p><img style="display: block; margin-left: auto; margin-right: auto;" src="https://www.ctexcel.com/uk/assets/C7Zlsjsi.png" alt="" width="1200" height="313" /></p>
<div style="border: 2px solid #666; border-radius: 16px; padding: 20px; font-family: \'Microsoft YaHei\',sans-serif; background: #; width: 100%; box-sizing: border-box; margin: 0;"><!-- 1. 产品介绍 -->
<div style="background: #2c3e50; color: #fff; padding: 10px 14px; border-radius: 8px; margin-bottom: 12px; font-weight: bold;">📡 产品介绍 &mdash; 英国中国电信 CTExcel 预付卡（中国大陆流量包）</div>
<div style="padding: 10px; line-height: 1.6;"><strong>CTExcel 英国已回国半年卡</strong> 提供专属的中国大陆流量套餐，适合在英国长期居住、学习或商务往来的用户。</div>
<div style="padding: 10px; line-height: 1.6;">该套餐可直接访问 WhatsApp、Outlook、ChatGPT 等常用应用，无需额外设置，确保通信与工作学习的便利。</div>
<!-- 2. 套餐详情 -->
<div style="background: #34495e; color: #fff; padding: 10px 14px; border-radius: 8px; margin: 16px 0 12px; font-weight: bold;">✨ 套餐详情</div>
<div style="padding: 10px; line-height: 1.6;">&bull; 套餐内容：<strong>50GB 中国大陆流量 + 英国号码</strong><br />&bull; 套餐价格：&pound;40.00 / 180 天 <span style="color: #e03e2d;">（因已激活所以可能会低于此有效期）</span><br />&bull; 有效期：最长 半<strong>&nbsp;年</strong><br />&bull; 支持应用：WhatsApp、Outlook、ChatGPT 等，无需额外设置即可使用。</div>
<!-- 3. 套餐外中国漫游费用 -->
<div style="background: #276CF5; color: #fff; padding: 10px 14px; border-radius: 8px; margin: 16px 0 12px; font-weight: bold;">🧾套餐外中国漫游费用</div>
<div style="padding: 10px; line-height: 1.6;">&bull; 拨打：&pound; 0.20 / 分钟，接听：&pound; 0.05 / 分钟<br />&bull; 发送短信：&pound; 0.1 / 条，接收短信：免费<br />&bull; 套餐外流量：&pound; 0.005 / MB</div>
<!-- 3. 优点 -->
<div style="background: #7f8c8d; color: #fff; padding: 10px 14px; border-radius: 8px; margin: 16px 0 12px; font-weight: bold;">💳 优点</div>
<div style="padding: 10px; line-height: 1.6;">&bull; 长效套餐，有效期最长 180 天；<br />&bull; 价格合理，适合长期使用；<br />&bull; 无需复杂配置，开卡即用；<br />&bull; 支持常用国际与国内应用，通信无障碍。</div>
<!-- 4. 使用说明 -->
<div style="background: #16a085; color: #fff; padding: 10px 14px; border-radius: 8px; margin: 16px 0 12px; font-weight: bold;">🔒 使用说明</div>
<div style="padding: 10px; line-height: 1.6;">&bull; 插入 CTExcel SIM 卡后即可使用；<br />&bull; 确保设备支持并开启数据服务；<br />&bull; 套餐有效期为 180 天 <span style="color: #e03e2d;">（因已激活所以可能会低于此有效期）</span>，到期需续费；<br />&bull; 未续费将导致服务中断，需重新充值激活。</div>
<!-- 5. 注意事项 -->
<div style="background: #8e44ad; color: #fff; padding: 10px 14px; border-radius: 8px; margin: 16px 0 12px; font-weight: bold;">📎 注意事项</div>
<div style="padding: 10px; line-height: 1.6;"><strong><span style="color: #e03e2d;">&bull; 已激活，剩余有效期可能在 170～180 天左右甚至更少；</span></strong><br />&bull; 中国大陆流量包需在有效期内使用，过期失效；<br />&bull; 建议用户在到期前 7 天完成续费。</div>
<!-- 6. 免责声明 -->
<div style="background: #c0392b; color: #fff; padding: 10px 14px; border-radius: 8px; margin: 16px 0 12px; font-weight: bold;">⚠️ 免责声明</div>
<div style="padding: 10px; line-height: 1.6;">本店为第三方，以上内容仅供参考，如需准确无误信息建议咨询运营商客服核实。<br />境外卡可能会受双边地区政策影响，运营商保留随时更改使用权益而不做另行通知。</div>
<!-- 7. 转载声明 -->
<div style="background: #7f8c8d; color: #fff; padding: 10px 14px; border-radius: 8px; margin: 16px 0 12px; font-weight: bold;">📄 转载声明</div>
<div style="padding: 10px; line-height: 1.6;">本文内容源自 SIM 卡之家，可能包含未知的错误，转载请注明出处。</div>
</div>
              </div>',-1,0),
(57,15,'美国流量15gb无号','有效期1年（365天）',155.00,1,57,'支持实体/eSIM','/uploads/simcardhome/a843e86a47471f12eed0746d0a88c840.jpeg','',-1,0),
(58,15,'美国流量20gb无号','有效期1年（365天）',168.00,1,58,'支持实体/eSIM','/uploads/simcardhome/a843e86a47471f12eed0746d0a88c840.jpeg','',-1,0),
(59,15,'美国流量50gb无号','有效期180天',270.00,1,59,'支持实体/eSIM','/uploads/simcardhome/a843e86a47471f12eed0746d0a88c840.jpeg','',-1,0),
(60,15,'澳门IP流量12gb无号','有效期30天',108.00,1,60,'','','',-1,0),
(61,15,'澳门IP流量15gb无号','有效期365天',155.00,1,61,'','','',-1,0),
(62,15,'澳门IP流量18gb无号','有效期365天',172.00,1,62,'','','',-1,0),
(63,15,'澳门IP流量30gb无号','有效期180天',235.00,1,63,'','','',-1,0),
(64,15,'澳门IP流量60gb无号','有效期180天',355.00,1,64,'','','',-1,0),
(65,10,'IOT 15gb','有效期365天',155.00,1,65,'','/uploads/simcardhome/f28ce84c8fb0a2617c7b102457345251.jpeg','<div class="row">
                <main>
<section style="max-width: 420px; margin: 16px auto; padding: 14px 16px; border: 1px solid #e5e7eb; border-radius: 12px; box-shadow: 0 2px 8px rgba(0,0,0,0.05);" aria-label="台湾IP流量卡套餐">
<h1 style="display: flex; align-items: center; gap: 8px; font-weight: bold; font-size: 16px; margin: 0 0 10px;">🇯🇵 日本IP流量卡 - 物联网</h1>
<p>覆盖区域：中国、香港、澳门、新加坡、马来西亚、泰国、日本、韩国、台湾、越南、印尼<span style="font-family: -apple-system, BlinkMacSystemFont, \'Segoe UI\', Roboto, Oxygen, Ubuntu, Cantarell, \'Open Sans\', \'Helvetica Neue\', sans-serif;">、柬埔寨</span><span style="font-family: -apple-system, BlinkMacSystemFont, \'Segoe UI\', Roboto, Oxygen, Ubuntu, Cantarell, \'Open Sans\', \'Helvetica Neue\', sans-serif;">、阿联酋</span></p>
<div style="display: grid; grid-template-columns: 1fr auto; gap: 8px; align-items: center; padding: 10px 0; border-top: none;">
<div style="display: flex; flex-wrap: wrap; align-items: center; gap: 8px; font-size: 14px;"><span style="font-weight: bold; color: #2563eb; background: #eff6ff; border: 1px solid #dbeafe; border-radius: 8px; padding: 2px 8px;">💾 15GB</span> <span style="color: #6b7280; display: inline-flex; align-items: center; gap: 6px;">📅 365天</span></div>
<div style="font-weight: bold; font-size: 15px; background: #fff7ed; color: #c2410c; border: 1px solid #fde68a; border-radius: 8px; padding: 4px 10px; white-space: nowrap;">💰 145&yen;</div>
</div>
<div style="display: grid; grid-template-columns: 1fr auto; gap: 8px; align-items: center; padding: 10px 0; border-top: 1px solid #e5e7eb;">
<div style="display: flex; flex-wrap: wrap; align-items: center; gap: 8px; font-size: 14px;"><span style="font-weight: bold; color: #2563eb; background: #eff6ff; border: 1px solid #dbeafe; border-radius: 8px; padding: 2px 8px;">💾 20GB</span> <span style="color: #6b7280; display: inline-flex; align-items: center; gap: 6px;">📅 365天</span></div>
<div style="font-weight: bold; font-size: 15px; background: #fff7ed; color: #c2410c; border: 1px solid #fde68a; border-radius: 8px; padding: 4px 10px; white-space: nowrap;">💰 165&yen;</div>
</div>
<div style="display: grid; grid-template-columns: 1fr auto; gap: 8px; align-items: center; padding: 10px 0; border-top: 1px solid #e5e7eb;">
<div style="display: flex; flex-wrap: wrap; align-items: center; gap: 8px; font-size: 14px;"><span style="font-weight: bold; color: #2563eb; background: #eff6ff; border: 1px solid #dbeafe; border-radius: 8px; padding: 2px 8px;">💾 50GB</span> <span style="color: #6b7280; display: inline-flex; align-items: center; gap: 6px;">📅 180天</span></div>
<div style="font-weight: bold; font-size: 15px; background: #fff7ed; color: #c2410c; border: 1px solid #fde68a; border-radius: 8px; padding: 4px 10px; white-space: nowrap;">💰 265&yen;</div>
</div>
<div style="margin-top: 8px; color: #6b7280; font-size: 12px; display: flex; align-items: center; gap: 6px;">🔒 免实名 ｜ 🌍 固定日本IP ｜ ⚡ 即插即用</div>
</section>
</main>
              </div>',-1,0),
(66,10,'IOT 20gb','有效期365天',170.00,1,66,'','/uploads/simcardhome/f28ce84c8fb0a2617c7b102457345251.jpeg','<div class="row">
                <main>
<section style="max-width: 420px; margin: 16px auto; padding: 14px 16px; border: 1px solid #e5e7eb; border-radius: 12px; box-shadow: 0 2px 8px rgba(0,0,0,0.05);" aria-label="台湾IP流量卡套餐">
<h1 style="display: flex; align-items: center; gap: 8px; font-weight: bold; font-size: 16px; margin: 0 0 10px;">🇯🇵 日本IP流量卡 - 物联网</h1>
<p>覆盖区域：中国、香港、澳门、新加坡、马来西亚、泰国、日本、韩国、台湾、越南、印尼<span style="font-family: -apple-system, BlinkMacSystemFont, \'Segoe UI\', Roboto, Oxygen, Ubuntu, Cantarell, \'Open Sans\', \'Helvetica Neue\', sans-serif;">、柬埔寨</span><span style="font-family: -apple-system, BlinkMacSystemFont, \'Segoe UI\', Roboto, Oxygen, Ubuntu, Cantarell, \'Open Sans\', \'Helvetica Neue\', sans-serif;">、阿联酋</span></p>
<div style="display: grid; grid-template-columns: 1fr auto; gap: 8px; align-items: center; padding: 10px 0; border-top: none;">
<div style="display: flex; flex-wrap: wrap; align-items: center; gap: 8px; font-size: 14px;"><span style="font-weight: bold; color: #2563eb; background: #eff6ff; border: 1px solid #dbeafe; border-radius: 8px; padding: 2px 8px;">💾 15GB</span> <span style="color: #6b7280; display: inline-flex; align-items: center; gap: 6px;">📅 365天</span></div>
<div style="font-weight: bold; font-size: 15px; background: #fff7ed; color: #c2410c; border: 1px solid #fde68a; border-radius: 8px; padding: 4px 10px; white-space: nowrap;">💰 145&yen;</div>
</div>
<div style="display: grid; grid-template-columns: 1fr auto; gap: 8px; align-items: center; padding: 10px 0; border-top: 1px solid #e5e7eb;">
<div style="display: flex; flex-wrap: wrap; align-items: center; gap: 8px; font-size: 14px;"><span style="font-weight: bold; color: #2563eb; background: #eff6ff; border: 1px solid #dbeafe; border-radius: 8px; padding: 2px 8px;">💾 20GB</span> <span style="color: #6b7280; display: inline-flex; align-items: center; gap: 6px;">📅 365天</span></div>
<div style="font-weight: bold; font-size: 15px; background: #fff7ed; color: #c2410c; border: 1px solid #fde68a; border-radius: 8px; padding: 4px 10px; white-space: nowrap;">💰 165&yen;</div>
</div>
<div style="display: grid; grid-template-columns: 1fr auto; gap: 8px; align-items: center; padding: 10px 0; border-top: 1px solid #e5e7eb;">
<div style="display: flex; flex-wrap: wrap; align-items: center; gap: 8px; font-size: 14px;"><span style="font-weight: bold; color: #2563eb; background: #eff6ff; border: 1px solid #dbeafe; border-radius: 8px; padding: 2px 8px;">💾 50GB</span> <span style="color: #6b7280; display: inline-flex; align-items: center; gap: 6px;">📅 180天</span></div>
<div style="font-weight: bold; font-size: 15px; background: #fff7ed; color: #c2410c; border: 1px solid #fde68a; border-radius: 8px; padding: 4px 10px; white-space: nowrap;">💰 265&yen;</div>
</div>
<div style="margin-top: 8px; color: #6b7280; font-size: 12px; display: flex; align-items: center; gap: 6px;">🔒 免实名 ｜ 🌍 固定日本IP ｜ ⚡ 即插即用</div>
</section>
</main>
              </div>',-1,0),
(67,10,'IOT 50gb','有效期180天',270.00,1,67,'','/uploads/simcardhome/f28ce84c8fb0a2617c7b102457345251.jpeg','<div class="row">
                <main>
<section style="max-width: 420px; margin: 16px auto; padding: 14px 16px; border: 1px solid #e5e7eb; border-radius: 12px; box-shadow: 0 2px 8px rgba(0,0,0,0.05);" aria-label="台湾IP流量卡套餐">
<h1 style="display: flex; align-items: center; gap: 8px; font-weight: bold; font-size: 16px; margin: 0 0 10px;">🇯🇵 日本IP流量卡 - 物联网</h1>
<p>覆盖区域：中国、香港、澳门、新加坡、马来西亚、泰国、日本、韩国、台湾、越南、印尼<span style="font-family: -apple-system, BlinkMacSystemFont, \'Segoe UI\', Roboto, Oxygen, Ubuntu, Cantarell, \'Open Sans\', \'Helvetica Neue\', sans-serif;">、柬埔寨</span><span style="font-family: -apple-system, BlinkMacSystemFont, \'Segoe UI\', Roboto, Oxygen, Ubuntu, Cantarell, \'Open Sans\', \'Helvetica Neue\', sans-serif;">、阿联酋</span></p>
<div style="display: grid; grid-template-columns: 1fr auto; gap: 8px; align-items: center; padding: 10px 0; border-top: none;">
<div style="display: flex; flex-wrap: wrap; align-items: center; gap: 8px; font-size: 14px;"><span style="font-weight: bold; color: #2563eb; background: #eff6ff; border: 1px solid #dbeafe; border-radius: 8px; padding: 2px 8px;">💾 15GB</span> <span style="color: #6b7280; display: inline-flex; align-items: center; gap: 6px;">📅 365天</span></div>
<div style="font-weight: bold; font-size: 15px; background: #fff7ed; color: #c2410c; border: 1px solid #fde68a; border-radius: 8px; padding: 4px 10px; white-space: nowrap;">💰 145&yen;</div>
</div>
<div style="display: grid; grid-template-columns: 1fr auto; gap: 8px; align-items: center; padding: 10px 0; border-top: 1px solid #e5e7eb;">
<div style="display: flex; flex-wrap: wrap; align-items: center; gap: 8px; font-size: 14px;"><span style="font-weight: bold; color: #2563eb; background: #eff6ff; border: 1px solid #dbeafe; border-radius: 8px; padding: 2px 8px;">💾 20GB</span> <span style="color: #6b7280; display: inline-flex; align-items: center; gap: 6px;">📅 365天</span></div>
<div style="font-weight: bold; font-size: 15px; background: #fff7ed; color: #c2410c; border: 1px solid #fde68a; border-radius: 8px; padding: 4px 10px; white-space: nowrap;">💰 165&yen;</div>
</div>
<div style="display: grid; grid-template-columns: 1fr auto; gap: 8px; align-items: center; padding: 10px 0; border-top: 1px solid #e5e7eb;">
<div style="display: flex; flex-wrap: wrap; align-items: center; gap: 8px; font-size: 14px;"><span style="font-weight: bold; color: #2563eb; background: #eff6ff; border: 1px solid #dbeafe; border-radius: 8px; padding: 2px 8px;">💾 50GB</span> <span style="color: #6b7280; display: inline-flex; align-items: center; gap: 6px;">📅 180天</span></div>
<div style="font-weight: bold; font-size: 15px; background: #fff7ed; color: #c2410c; border: 1px solid #fde68a; border-radius: 8px; padding: 4px 10px; white-space: nowrap;">💰 265&yen;</div>
</div>
<div style="margin-top: 8px; color: #6b7280; font-size: 12px; display: flex; align-items: center; gap: 6px;">🔒 免实名 ｜ 🌍 固定日本IP ｜ ⚡ 即插即用</div>
</section>
</main>
              </div>',-1,0),
(68,16,'美国TOP-X eSIM 100条短信通话','',90.00,1,68,'','/uploads/simcardhome/3832ecfd55083460d68862b9adf672c0.jpeg','',-1,0),
(69,16,'美国TOP-X eSIM 无限短信通话','',135.00,1,69,'','/uploads/simcardhome/3832ecfd55083460d68862b9adf672c0.jpeg','',-1,0),
(70,16,'美国Que eSIM 无限套餐','',120.00,1,70,'可指定地区（巨推荐好用','','',-1,0),
(71,16,'美国Lyca eSIM无限套餐','',140.00,1,71,'可选洲区','','',-1,0),
(72,16,'美国Boom 100条短信','',95.00,1,72,'可选洲区','','',-1,0),
(73,16,'美国Boom 1500条短信','',110.00,1,73,'可选洲区','','',-1,0),
(74,16,'美国Boom 无限套餐','',125.00,1,74,'可选洲区','','',-1,0),
(75,17,'智利entel','',135.00,1,75,'','/uploads/simcardhome/59d24dde0d67823d3d441111a561b844.jpeg','',-1,0),
(76,17,'墨西哥telcel','',68.00,1,76,'4 6 8号段）空卡板充值30张起20','/uploads/simcardhome/9126b6531f48e30656df00e491071916.jpeg','<div class="row">
                <div style="border: 1px solid #ccc; border-radius: 12px; padding: 12px;">
<div style="background-color: #1976d2; color: #fff; text-shadow: 1px 1px 2px #000; border-radius: 6px; padding: 6px; margin-bottom: 10px;">📶 运营商介绍</div>
<p style="margin: 0 0 12px 0;">Telcel（Radiomóvil Dipsa）隶属于América Móvil，是墨西哥最大的移动网络运营商，提供全国4G/5G覆盖。</p>
<div style="background-color: #388e3c; color: #fff; text-shadow: 1px 1px 2px #000; border-radius: 6px; padding: 6px; margin-bottom: 10px;">✨ 产品亮点</div>
<p style="margin: 0 0 12px 0;">• “Amigo”预付系列灵活多档，从170 MXN/2 GB起，含无限国内通话与短信；<br />• 支持4G LTE、VoLTE和Wi-Fi Calling；<br />• Mi Telcel App自助管理套餐与流量。</p>
<div style="background-color: #fbc02d; color: #fff; text-shadow: 1px 1px 2px #000; border-radius: 6px; padding: 6px; margin-bottom: 10px;">💳 卡套餐介绍</div>
<p style="margin: 0 0 12px 0;">• 插卡后最多150天有效期；<br />• **170 MXN**：2 GB数据 + 无限通话/短信，30天有效；<br />• **255 MXN**：3.5 GB数据 + 无限通话/短信，30天有效；<br />• 更多套餐可按需在App或USSD购买。</p>
<div style="background-color: #d32f2f; color: #fff; text-shadow: 1px 1px 2px #000; border-radius: 6px; padding: 6px; margin-bottom: 10px;">🔒 保号指南</div>
<p style="margin: 0 0 12px 0;">• 到手建议充值 50 MXN 避免影响接收验证等短信功能；<br />• 请在有信号的情况下充值，无信号情况下充值可能无法恢复服务。</p>
<div style="background-color: #0288d1; color: #fff; text-shadow: 1px 1px 2px #000; border-radius: 6px; padding: 6px; margin-bottom: 10px;">🌐 中国漫游资费</div>
<p style="margin: 0 0 12px 0;">• 数据漫游：5 MXN/MB；<br />• 语音通话：9 MXN/分钟；<br />• 接收短信：免费 / 发送短信：1 MXN/条；<br />• 建议购买国际漫游包或使用公共Wi-Fi。</p>
<div style="background-color: #7b1fa2; color: #fff; text-shadow: 1px 1px 2px #000; border-radius: 6px; padding: 6px; margin-bottom: 10px;">📝 实名登记</div>
<p style="margin: 0 0 12px 0;">• 本店购买的则无需进行登记收到可直接使用；<br />• <span style="text-decoration: line-through;">墨西哥居民提供RFC/INE，游客上传护照；</span><br />• <span style="text-decoration: line-through;">可通过Mi Telcel App或指定零售店完成。</span></p>
<div style="background-color: #388e3c; color: #fff; text-shadow: 1px 1px 2px #000; border-radius: 6px; padding: 6px; margin-bottom: 10px;">🔄 充值与自助服务</div>
<p style="margin: 0 0 12px 0;">• 支持Mi Telcel App、官网、USSD（*133#）及OXXO等多渠道充值；<br />• 支付方式包括信用卡、电子钱包等，实时到账。</p>
<div style="background-color: #e53935; color: #fff; text-shadow: 1px 1px 2px #000; border-radius: 6px; padding: 6px; margin-bottom: 10px;">⚠️ 免责声明</div>
<p style="margin: 0 0 12px 0;">本信息仅供参考，实际资费与服务以Telcel官方公告为准。</p>
<div style="background-color: #00897b; color: #fff; text-shadow: 1px 1px 2px #000; border-radius: 6px; padding: 6px;">📢 转载说明</div>
<p style="margin: 0;">本文内容仅限于内部交流，如需转载请注明出处：store.qiuye.fun.com</p>
</div>
              </div>',-1,0),
(77,17,'墨西哥telcel','',95.00,1,77,'5号段插卡即用','/uploads/simcardhome/9126b6531f48e30656df00e491071916.jpeg','<div class="row">
                <div style="border: 1px solid #ccc; border-radius: 12px; padding: 12px;">
<div style="background-color: #1976d2; color: #fff; text-shadow: 1px 1px 2px #000; border-radius: 6px; padding: 6px; margin-bottom: 10px;">📶 运营商介绍</div>
<p style="margin: 0 0 12px 0;">Telcel（Radiomóvil Dipsa）隶属于América Móvil，是墨西哥最大的移动网络运营商，提供全国4G/5G覆盖。</p>
<div style="background-color: #388e3c; color: #fff; text-shadow: 1px 1px 2px #000; border-radius: 6px; padding: 6px; margin-bottom: 10px;">✨ 产品亮点</div>
<p style="margin: 0 0 12px 0;">• “Amigo”预付系列灵活多档，从170 MXN/2 GB起，含无限国内通话与短信；<br />• 支持4G LTE、VoLTE和Wi-Fi Calling；<br />• Mi Telcel App自助管理套餐与流量。</p>
<div style="background-color: #fbc02d; color: #fff; text-shadow: 1px 1px 2px #000; border-radius: 6px; padding: 6px; margin-bottom: 10px;">💳 卡套餐介绍</div>
<p style="margin: 0 0 12px 0;">• 插卡后最多150天有效期；<br />• **170 MXN**：2 GB数据 + 无限通话/短信，30天有效；<br />• **255 MXN**：3.5 GB数据 + 无限通话/短信，30天有效；<br />• 更多套餐可按需在App或USSD购买。</p>
<div style="background-color: #d32f2f; color: #fff; text-shadow: 1px 1px 2px #000; border-radius: 6px; padding: 6px; margin-bottom: 10px;">🔒 保号指南</div>
<p style="margin: 0 0 12px 0;">• 到手建议充值 50 MXN 避免影响接收验证等短信功能；<br />• 请在有信号的情况下充值，无信号情况下充值可能无法恢复服务。</p>
<div style="background-color: #0288d1; color: #fff; text-shadow: 1px 1px 2px #000; border-radius: 6px; padding: 6px; margin-bottom: 10px;">🌐 中国漫游资费</div>
<p style="margin: 0 0 12px 0;">• 数据漫游：5 MXN/MB；<br />• 语音通话：9 MXN/分钟；<br />• 接收短信：免费 / 发送短信：1 MXN/条；<br />• 建议购买国际漫游包或使用公共Wi-Fi。</p>
<div style="background-color: #7b1fa2; color: #fff; text-shadow: 1px 1px 2px #000; border-radius: 6px; padding: 6px; margin-bottom: 10px;">📝 实名登记</div>
<p style="margin: 0 0 12px 0;">• 本店购买的则无需进行登记收到可直接使用；<br />• <span style="text-decoration: line-through;">墨西哥居民提供RFC/INE，游客上传护照；</span><br />• <span style="text-decoration: line-through;">可通过Mi Telcel App或指定零售店完成。</span></p>
<div style="background-color: #388e3c; color: #fff; text-shadow: 1px 1px 2px #000; border-radius: 6px; padding: 6px; margin-bottom: 10px;">🔄 充值与自助服务</div>
<p style="margin: 0 0 12px 0;">• 支持Mi Telcel App、官网、USSD（*133#）及OXXO等多渠道充值；<br />• 支付方式包括信用卡、电子钱包等，实时到账。</p>
<div style="background-color: #e53935; color: #fff; text-shadow: 1px 1px 2px #000; border-radius: 6px; padding: 6px; margin-bottom: 10px;">⚠️ 免责声明</div>
<p style="margin: 0 0 12px 0;">本信息仅供参考，实际资费与服务以Telcel官方公告为准。</p>
<div style="background-color: #00897b; color: #fff; text-shadow: 1px 1px 2px #000; border-radius: 6px; padding: 6px;">📢 转载说明</div>
<p style="margin: 0;">本文内容仅限于内部交流，如需转载请注明出处：store.qiuye.fun.com</p>
</div>
              </div>',-1,0),
(78,17,'意大利OPTIMA','有效期1年（365天）',210.00,1,78,'号段378','/uploads/simcardhome/cbd79e6cde980eb2cd156334962b7824.jpeg','',-1,0),
(79,17,'意大利1- Mobile','有效期1年（365天）',210.00,1,79,'号段377','/uploads/simcardhome/cbd79e6cde980eb2cd156334962b7824.jpeg','',-1,0),
(80,17,'葡萄牙Lyca','有效期3-6个月',165.00,1,80,'号段92','/uploads/simcardhome/9c484c4675665d2c71e6f87741b28313.png','',-1,0),
(81,17,'德国Variatel','',160.00,1,81,'号段151','','',-1,0),
(82,17,'德国Ortel','有效期1年（365天）',160.00,1,82,'100#回复2查有效期回复1查余额；号段178','/uploads/simcardhome/b0f23edc2d0f86e32f79ecc1bf3e985b.jpeg','',-1,0),
(83,17,'英国giffgaff','有效期3个月',72.00,1,83,'129#','/uploads/simcardhome/1eee7451db226ba2ace2a6e6cedcc15b.jpeg','<div class="row">
                <div style="border-radius: 10px; padding: 16px; font-family: sans-serif; font-size: 14px; line-height: 1.6; border: 1px solid #ccc;"><!-- 运营商介绍 -->
<h2 style="background-color: #6a1b9a; color: white; text-shadow: 1px 1px black; padding: 8px; border-radius: 5px; font-size: 16px;">📡 运营商介绍</h2>
<p style="font-family: sans-serif; font-size: 14px;">giffgaff 是基于 O₂ 网络的英国虚拟运营商，以社区驱动为特色，提供灵活无合约的预付费服务，支持 UK 及 EU 漫游。</p>
<!-- 产品亮点 -->
<h2 style="background-color: #2e7d32; color: white; text-shadow: 1px 1px black; padding: 8px; border-radius: 5px; font-size: 16px;">✨ 产品亮点</h2>
<ul style="font-family: sans-serif; font-size: 14px;">
<li>预付套餐（Goodybag）包含不限 UK 通话短信与多档流量</li>
<li>套餐可自动续订或提前激活</li>
<li>EU 漫游享&ldquo;内用如本地&rdquo;体验，含 5GB EU 流量上限&nbsp;</li>
<li>资费公开透明，超出后可按当前套餐费率扣费</li>
</ul>
<!-- 卡内包含 -->
<h2 style="background-color: #0277bd; color: white; text-shadow: 1px 1px black; padding: 8px; border-radius: 5px; font-size: 16px;">💳 卡内包含</h2>
<p style="font-family: sans-serif; font-size: 14px;">默认为官方原版未激活，如无货会替换为已激活免充值特供版（如需指定此款也可以备注里说明），有效期 &le; 6 个月（可能无法登录官网且可能无法通过官方渠道充值）</p>
<!-- 中国保号方法 -->
<h2 style="background-color: #f57c00; color: white; text-shadow: 1px 1px black; padding: 8px; border-radius: 5px; font-size: 16px;">🛡️ 在中国使用如何最低成本保号方法</h2>
<p style="font-family: sans-serif; font-size: 14px;">建议至少每 6 个月充值一次 PAYG 余额（如 &pound;5），确保 SIM 卡保持激活状态。</p>
<p style="font-family: sans-serif; font-size: 14px;">如需话费兑换券可点击 <a href="https://qiuye.fun" target="_blank" rel="noopener"><span style="color: #e03e2d;"><strong>补差</strong></span></a> （10英镑 数量 拍 169 / 15英镑 数量 拍 219 / 20英镑 数量 拍 279/ 30英镑 数量 拍 389）一同加入购物车结算。</p>
<!-- 中国漫游资费 -->
<h2 style="background-color: #c62828; color: white; text-shadow: 1px 1px black; padding: 8px; border-radius: 5px; font-size: 16px;">🌍 中国漫游使用资费</h2>
<ul>
<li class="li1" style="margin: 4px 0px 10px; font-variant-numeric: normal; font-variant-east-asian: normal; font-variant-alternates: normal; font-variant-position: normal; font-variant-emoji: normal; font-size-adjust: none; font-language-override: normal; font-kerning: auto; font-optical-sizing: auto; font-feature-settings: normal; font-variation-settings: normal; font-stretch: normal; line-height: normal;"><span style="color: #26221f; font-family: Ginto Copilot Variable;"><span style="font-size: 15px;">数据：每 MB 收费 20 便士</span></span><span style="color: #26221f; font-family: Ginto Copilot Variable;"><span style="font-size: 15px;">&nbsp;</span></span></li>
<li class="li1" style="margin: 4px 0px 10px; font-variant-numeric: normal; font-variant-east-asian: normal; font-variant-alternates: normal; font-variant-position: normal; font-variant-emoji: normal; font-size-adjust: none; font-language-override: normal; font-kerning: auto; font-optical-sizing: auto; font-feature-settings: normal; font-variation-settings: normal; font-stretch: normal; line-height: normal;"><span style="color: #26221f; font-family: Ginto Copilot Variable;"><span style="font-size: 15px;">通话与语音信箱（前 30 秒后按秒计费）：每分钟 &pound;1&nbsp;</span></span></li>
<li class="li1" style="margin: 4px 0px 10px; font-variant-numeric: normal; font-variant-east-asian: normal; font-variant-alternates: normal; font-variant-position: normal; font-variant-emoji: normal; font-size-adjust: none; font-language-override: normal; font-kerning: auto; font-optical-sizing: auto; font-feature-settings: normal; font-variation-settings: normal; font-stretch: normal; line-height: normal;"><span style="color: #26221f; font-family: Ginto Copilot Variable;"><span style="font-size: 15px;">接听电话（按分钟计费）：每分钟 &pound;1&nbsp;</span></span></li>
<li class="li1" style="margin: 4px 0px 10px; font-variant-numeric: normal; font-variant-east-asian: normal; font-variant-alternates: normal; font-variant-position: normal; font-variant-emoji: normal; font-size-adjust: none; font-language-override: normal; font-kerning: auto; font-optical-sizing: auto; font-feature-settings: normal; font-variation-settings: normal; font-stretch: normal; line-height: normal;"><span style="color: #26221f; font-family: Ginto Copilot Variable;"><span style="font-size: 15px;">发送短信：每条 30 便士&nbsp;</span></span></li>
<li class="li1" style="margin: 4px 0px 10px; font-variant-numeric: normal; font-variant-east-asian: normal; font-variant-alternates: normal; font-variant-position: normal; font-variant-emoji: normal; font-size-adjust: none; font-language-override: normal; font-kerning: auto; font-optical-sizing: auto; font-feature-settings: normal; font-variation-settings: normal; font-stretch: normal; line-height: normal;"><span style="color: #26221f; font-family: Ginto Copilot Variable;"><span style="font-size: 15px;">接收短信：免费&nbsp;</span></span></li>
<li class="li1" style="margin: 4px 0px 10px; font-variant-numeric: normal; font-variant-east-asian: normal; font-variant-alternates: normal; font-variant-position: normal; font-variant-emoji: normal; font-size-adjust: none; font-language-override: normal; font-kerning: auto; font-optical-sizing: auto; font-feature-settings: normal; font-variation-settings: normal; font-stretch: normal; line-height: normal;"><span style="color: #26221f; font-family: Ginto Copilot Variable;"><span style="font-size: 15px;">发送彩信 (MMS) 至英国/欧盟手机：每条 30 便士&nbsp;</span></span></li>
<li class="li1" style="margin: 4px 0px 10px; font-variant-numeric: normal; font-variant-east-asian: normal; font-variant-alternates: normal; font-variant-position: normal; font-variant-emoji: normal; font-size-adjust: none; font-language-override: normal; font-kerning: auto; font-optical-sizing: auto; font-feature-settings: normal; font-variation-settings: normal; font-stretch: normal; line-height: normal;"><span style="color: #26221f; font-family: Ginto Copilot Variable;"><span style="font-size: 15px;">发送彩信 (MMS) 至其他地区手机：每条 24 便士</span></span></li>
<li class="li1" style="margin: 4px 0px 10px; font-variant-numeric: normal; font-variant-east-asian: normal; font-variant-alternates: normal; font-variant-position: normal; font-variant-emoji: normal; font-size-adjust: none; font-language-override: normal; font-kerning: auto; font-optical-sizing: auto; font-feature-settings: normal; font-variation-settings: normal; font-stretch: normal; line-height: normal;"><span style="color: #26221f; font-family: Ginto Copilot Variable;"><span style="font-size: 15px;">此信息摘自官网，如需实时资费可访问 <a href="https://www.giffgaff.com/roaming-charges" target="_blank" rel="noopener">此链接</a> 了解</span></span></li>
</ul>
<!-- 实名登记的要求 -->
<h2 style="background-color: #6d4c41; color: white; text-shadow: 1px 1px black; padding: 8px; border-radius: 5px; font-size: 16px;">📝 实名登记的要求</h2>
<p style="font-family: sans-serif; font-size: 14px;">激活 SIM 卡时无需额外实名登记，通过官网或应用在线激活。</p>
<!-- 充值及自助服务 -->
<h2 style="background-color: #00897b; color: white; text-shadow: 1px 1px black; padding: 8px; border-radius: 5px; font-size: 16px;">🔧 充值以及自助服务</h2>
<ul>
<li><span style="font-family: sans-serif;"><span style="font-size: 14px;">查询 SIM 号码：发送 [NUMBER] 到 43430 </span></span></li>
<li><span style="font-family: sans-serif;"><span style="font-size: 14px;">查询话费余额：直接拨打 *[100#] </span></span></li>
<li><span style="font-family: sans-serif;"><span style="font-size: 14px;">关闭语音信箱：直接拨打 [##002#]&nbsp;</span></span></li>
<li><span style="font-family: sans-serif;"><span style="font-size: 14px;">打开语音信箱：直接拨打 **[6144310*20#]</span></span></li>
</ul>
<!-- 免责声明和转载说明 -->
<h2 style="background-color: #455a64; color: white; text-shadow: 1px 1px black; padding: 8px; border-radius: 5px; font-size: 16px;">⚠️ 免责声明和转载说明</h2>
<p style="font-family: sans-serif; font-size: 14px;">以上信息仅供参考，可能包含不可预知的错误或不可用。如需准确信息，具体资费和服务内容以 giffgaff 官方公布为准。如有必要还可咨询运营商客服。如需转载，请注明。</p>
</div>
              </div>',-1,0),
(84,17,'英国giffgaff','有效期6个月',72.00,1,84,'文档取号码','/uploads/simcardhome/1eee7451db226ba2ace2a6e6cedcc15b.jpeg','<div class="row">
                <div style="border-radius: 10px; padding: 16px; font-family: sans-serif; font-size: 14px; line-height: 1.6; border: 1px solid #ccc;"><!-- 运营商介绍 -->
<h2 style="background-color: #6a1b9a; color: white; text-shadow: 1px 1px black; padding: 8px; border-radius: 5px; font-size: 16px;">📡 运营商介绍</h2>
<p style="font-family: sans-serif; font-size: 14px;">giffgaff 是基于 O₂ 网络的英国虚拟运营商，以社区驱动为特色，提供灵活无合约的预付费服务，支持 UK 及 EU 漫游。</p>
<!-- 产品亮点 -->
<h2 style="background-color: #2e7d32; color: white; text-shadow: 1px 1px black; padding: 8px; border-radius: 5px; font-size: 16px;">✨ 产品亮点</h2>
<ul style="font-family: sans-serif; font-size: 14px;">
<li>预付套餐（Goodybag）包含不限 UK 通话短信与多档流量</li>
<li>套餐可自动续订或提前激活</li>
<li>EU 漫游享&ldquo;内用如本地&rdquo;体验，含 5GB EU 流量上限&nbsp;</li>
<li>资费公开透明，超出后可按当前套餐费率扣费</li>
</ul>
<!-- 卡内包含 -->
<h2 style="background-color: #0277bd; color: white; text-shadow: 1px 1px black; padding: 8px; border-radius: 5px; font-size: 16px;">💳 卡内包含</h2>
<p style="font-family: sans-serif; font-size: 14px;">默认为官方原版未激活，如无货会替换为已激活免充值特供版（如需指定此款也可以备注里说明），有效期 &le; 6 个月（可能无法登录官网且可能无法通过官方渠道充值）</p>
<!-- 中国保号方法 -->
<h2 style="background-color: #f57c00; color: white; text-shadow: 1px 1px black; padding: 8px; border-radius: 5px; font-size: 16px;">🛡️ 在中国使用如何最低成本保号方法</h2>
<p style="font-family: sans-serif; font-size: 14px;">建议至少每 6 个月充值一次 PAYG 余额（如 &pound;5），确保 SIM 卡保持激活状态。</p>
<p style="font-family: sans-serif; font-size: 14px;">如需话费兑换券可点击 <a href="https://qiuye.fun" target="_blank" rel="noopener"><span style="color: #e03e2d;"><strong>补差</strong></span></a> （10英镑 数量 拍 169 / 15英镑 数量 拍 219 / 20英镑 数量 拍 279/ 30英镑 数量 拍 389）一同加入购物车结算。</p>
<!-- 中国漫游资费 -->
<h2 style="background-color: #c62828; color: white; text-shadow: 1px 1px black; padding: 8px; border-radius: 5px; font-size: 16px;">🌍 中国漫游使用资费</h2>
<ul>
<li class="li1" style="margin: 4px 0px 10px; font-variant-numeric: normal; font-variant-east-asian: normal; font-variant-alternates: normal; font-variant-position: normal; font-variant-emoji: normal; font-size-adjust: none; font-language-override: normal; font-kerning: auto; font-optical-sizing: auto; font-feature-settings: normal; font-variation-settings: normal; font-stretch: normal; line-height: normal;"><span style="color: #26221f; font-family: Ginto Copilot Variable;"><span style="font-size: 15px;">数据：每 MB 收费 20 便士</span></span><span style="color: #26221f; font-family: Ginto Copilot Variable;"><span style="font-size: 15px;">&nbsp;</span></span></li>
<li class="li1" style="margin: 4px 0px 10px; font-variant-numeric: normal; font-variant-east-asian: normal; font-variant-alternates: normal; font-variant-position: normal; font-variant-emoji: normal; font-size-adjust: none; font-language-override: normal; font-kerning: auto; font-optical-sizing: auto; font-feature-settings: normal; font-variation-settings: normal; font-stretch: normal; line-height: normal;"><span style="color: #26221f; font-family: Ginto Copilot Variable;"><span style="font-size: 15px;">通话与语音信箱（前 30 秒后按秒计费）：每分钟 &pound;1&nbsp;</span></span></li>
<li class="li1" style="margin: 4px 0px 10px; font-variant-numeric: normal; font-variant-east-asian: normal; font-variant-alternates: normal; font-variant-position: normal; font-variant-emoji: normal; font-size-adjust: none; font-language-override: normal; font-kerning: auto; font-optical-sizing: auto; font-feature-settings: normal; font-variation-settings: normal; font-stretch: normal; line-height: normal;"><span style="color: #26221f; font-family: Ginto Copilot Variable;"><span style="font-size: 15px;">接听电话（按分钟计费）：每分钟 &pound;1&nbsp;</span></span></li>
<li class="li1" style="margin: 4px 0px 10px; font-variant-numeric: normal; font-variant-east-asian: normal; font-variant-alternates: normal; font-variant-position: normal; font-variant-emoji: normal; font-size-adjust: none; font-language-override: normal; font-kerning: auto; font-optical-sizing: auto; font-feature-settings: normal; font-variation-settings: normal; font-stretch: normal; line-height: normal;"><span style="color: #26221f; font-family: Ginto Copilot Variable;"><span style="font-size: 15px;">发送短信：每条 30 便士&nbsp;</span></span></li>
<li class="li1" style="margin: 4px 0px 10px; font-variant-numeric: normal; font-variant-east-asian: normal; font-variant-alternates: normal; font-variant-position: normal; font-variant-emoji: normal; font-size-adjust: none; font-language-override: normal; font-kerning: auto; font-optical-sizing: auto; font-feature-settings: normal; font-variation-settings: normal; font-stretch: normal; line-height: normal;"><span style="color: #26221f; font-family: Ginto Copilot Variable;"><span style="font-size: 15px;">接收短信：免费&nbsp;</span></span></li>
<li class="li1" style="margin: 4px 0px 10px; font-variant-numeric: normal; font-variant-east-asian: normal; font-variant-alternates: normal; font-variant-position: normal; font-variant-emoji: normal; font-size-adjust: none; font-language-override: normal; font-kerning: auto; font-optical-sizing: auto; font-feature-settings: normal; font-variation-settings: normal; font-stretch: normal; line-height: normal;"><span style="color: #26221f; font-family: Ginto Copilot Variable;"><span style="font-size: 15px;">发送彩信 (MMS) 至英国/欧盟手机：每条 30 便士&nbsp;</span></span></li>
<li class="li1" style="margin: 4px 0px 10px; font-variant-numeric: normal; font-variant-east-asian: normal; font-variant-alternates: normal; font-variant-position: normal; font-variant-emoji: normal; font-size-adjust: none; font-language-override: normal; font-kerning: auto; font-optical-sizing: auto; font-feature-settings: normal; font-variation-settings: normal; font-stretch: normal; line-height: normal;"><span style="color: #26221f; font-family: Ginto Copilot Variable;"><span style="font-size: 15px;">发送彩信 (MMS) 至其他地区手机：每条 24 便士</span></span></li>
<li class="li1" style="margin: 4px 0px 10px; font-variant-numeric: normal; font-variant-east-asian: normal; font-variant-alternates: normal; font-variant-position: normal; font-variant-emoji: normal; font-size-adjust: none; font-language-override: normal; font-kerning: auto; font-optical-sizing: auto; font-feature-settings: normal; font-variation-settings: normal; font-stretch: normal; line-height: normal;"><span style="color: #26221f; font-family: Ginto Copilot Variable;"><span style="font-size: 15px;">此信息摘自官网，如需实时资费可访问 <a href="https://www.giffgaff.com/roaming-charges" target="_blank" rel="noopener">此链接</a> 了解</span></span></li>
</ul>
<!-- 实名登记的要求 -->
<h2 style="background-color: #6d4c41; color: white; text-shadow: 1px 1px black; padding: 8px; border-radius: 5px; font-size: 16px;">📝 实名登记的要求</h2>
<p style="font-family: sans-serif; font-size: 14px;">激活 SIM 卡时无需额外实名登记，通过官网或应用在线激活。</p>
<!-- 充值及自助服务 -->
<h2 style="background-color: #00897b; color: white; text-shadow: 1px 1px black; padding: 8px; border-radius: 5px; font-size: 16px;">🔧 充值以及自助服务</h2>
<ul>
<li><span style="font-family: sans-serif;"><span style="font-size: 14px;">查询 SIM 号码：发送 [NUMBER] 到 43430 </span></span></li>
<li><span style="font-family: sans-serif;"><span style="font-size: 14px;">查询话费余额：直接拨打 *[100#] </span></span></li>
<li><span style="font-family: sans-serif;"><span style="font-size: 14px;">关闭语音信箱：直接拨打 [##002#]&nbsp;</span></span></li>
<li><span style="font-family: sans-serif;"><span style="font-size: 14px;">打开语音信箱：直接拨打 **[6144310*20#]</span></span></li>
</ul>
<!-- 免责声明和转载说明 -->
<h2 style="background-color: #455a64; color: white; text-shadow: 1px 1px black; padding: 8px; border-radius: 5px; font-size: 16px;">⚠️ 免责声明和转载说明</h2>
<p style="font-family: sans-serif; font-size: 14px;">以上信息仅供参考，可能包含不可预知的错误或不可用。如需准确信息，具体资费和服务内容以 giffgaff 官方公布为准。如有必要还可咨询运营商客服。如需转载，请注明。</p>
</div>
              </div>',-1,0),
(85,17,'英国tesco','有效期3-6个月',72.00,1,85,'包装带号码','/uploads/simcardhome/1f780f27bb29c195555e40e192a9aaea.jpeg','',-1,0),
(86,17,'英国Lyca','有效期3-6个月',58.00,1,86,'需2g基站使用 ','/uploads/simcardhome/9c484c4675665d2c71e6f87741b28313.png','',-1,0),
(87,17,'英国Lebara','有效期3-6个月',65.00,1,87,'#100#取号码，需2g基站使用 ','/uploads/simcardhome/aa1b7debb77c41040ec2c1e0ed084cb6.jpeg','',-1,0),
(88,17,'法国Orange','有效期6个月',170.00,1,88,'','/uploads/simcardhome/83bc5bf87b37384c68d990605f7e0ea0.jpeg','<div class="row">
                <p><img style="display: block; margin-left: auto; margin-right: auto;" src="https://upload.wikimedia.org/wikipedia/commons/thumb/c/c8/Orange_logo.svg/960px-Orange_logo.svg.png" alt="" width="200" height="200" /></p>
<div style="border: 2px solid #666; border-radius: 16px; padding: 20px; background: none; max-width: 980px; margin: 0 auto;"><!-- 1. 产品介绍 -->
<div style="background: #2c3e50; color: #fff; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">📡 产品介绍 &mdash; 法国 Orange 预付卡</div>
<div class="tm-card"><strong>Orange</strong> 是法国最大的电信运营商之一，前身为 France T&eacute;l&eacute;com，总部位于巴黎。Orange 在欧洲、非洲、中东等地区拥有广泛的网络覆盖和用户群体，提供移动通信、固定电话、宽带和电视服务。其预付卡（Mobicarte）以灵活、无合约、可自由充值著称，适合短期旅行或临时使用。<strong>法国 Orange 预付卡</strong> 提供法国本地号码，自带有效期最长 <strong>三个月</strong>。如需要具体功能需用户自费测试。</div>
<!-- 2. 套餐详情 -->
<div style="background: #34495e; color: #fff; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">✨ 套餐详情</div>
<div class="tm-card">&bull; 首月赠送：20GB 高速数据（先到先得，随时截止，不另行通知）<br />&bull; 有效期：三个月，自购买日起算<br />&bull; 覆盖地区：含中国<br />&bull; 话音/短信/上网：如需使用接收短信以外功能，建议用户自费测试<br />&bull; SIM 类型：Nano、Micro、Normal 三合一设计，适合各款手机。</div>
<!-- 3. 使用收费标准 -->
<div style="background: #16a085; color: #fff; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">💰 使用收费标准</div>
<div class="tm-card">&bull; 在法国：<br />&nbsp;&nbsp;◦ 本地通话：约 &euro;0.20/分钟<br />&nbsp;&nbsp;◦ 本地短信：约 &euro;0.10/条<br />&nbsp;&nbsp;◦ 数据：赠送 20GB&nbsp;<br /><br />&bull; 在中国：<br />&nbsp;&nbsp;◦ 漫游通话：约 &euro;1.50/分钟<br />&nbsp;&nbsp;◦ 漫游短信：约 &euro;0.30/条<br />&nbsp;&nbsp;◦ 漫游数据：约 &euro;0.05/MB，建议购买漫游数据包以降低费用。</div>
<!-- 4. 续费规则 -->
<div style="background: #8e44ad; color: #fff; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">🔄 续费规则</div>
<div class="tm-card">&bull; 卡有效期三个月，到期后需续费&nbsp;<br />&bull; 续期时长：每次充值最长可延期半年（180 日）<br />&bull; 续费后可继续使用语音、短信和数据服务（自费测试）。</div>
<!-- 5. 注意事项 -->
<div style="background: #2980b9; color: #fff; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">📎 注意事项</div>
<div class="tm-card">&bull; 除接收短信功能外需用户自费测试<br />&bull; 首月赠送的 20GB 数据为限时优惠，随时可能截止<br />&bull; 超过有效期或未续费，号码自动失效，无法恢复。</div>
<!-- 6. 免责声明 -->
<div style="background: #c0392b; color: #fff; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">⚠️ 免责声明</div>
<div class="tm-card">本文为整理版介绍，可能因时效问题包含错误。实际套餐、资费与条款还请以 <strong>Orange 法国官网公告</strong> 为准。</div>
</div>
              </div>',-1,0),
(89,17,'法国Syma','有效期1年（365天）',145.00,1,89,'拨号148#或发送NUM到20555取号码 ，需2g基站使用 ','','',-1,0),
(90,17,'美国黑红T-Mobile','',170.00,1,90,'5起发货','/uploads/simcardhome/e861366d1da3eaa56cb2132e41146e60.jpeg','',-1,0),
(91,17,'美国 T-Mobile','有效期30天',90.00,1,91,'续费38 T-Mobile网络','/uploads/simcardhome/e861366d1da3eaa56cb2132e41146e60.jpeg','',-1,0),
(92,17,'美国NCK 100条套餐','',90.00,1,92,'','','',-1,0),
(93,17,'美国NCK 100条通话 无限短信','',110.00,1,93,'','','',-1,0),
(94,17,'美国NCK 无限短信通话','',125.00,1,94,'','','',-1,0),
(95,17,'美国USA','有效期30天',90.00,1,95,'取号129#续费38','','',-1,0),
(96,17,'美国ENC','有效期30天',100.00,1,96,'官方激活 设置本机看号，需苹果机配合美国节点使用','/uploads/simcardhome/944c08d786c03bb74f2d83b96629d6eb.png','<div class="row">
                <p><img style="display: block; margin-left: auto; margin-right: auto;" src="https://www.encmobile.com/img/banner01.499a9cc7.png" alt="" /></p>
<div style="border: 1px solid #ccc; border-radius: 12px; padding: 12px; font-family: Arial, sans-serif;">
<div style="background-color: #1976d2; color: #fff; text-shadow: 1px 1px 2px #000; border-radius: 6px; padding: 6px; margin-bottom: 10px;">📶 运营商介绍</div>
<p style="margin: 0 0 12px 0;">ENC Mobile（迎客移动）是一家总部位于美国洛杉矶的虚拟运营商（MVNO），使用T-Mobile网络，专为华人用户提供通信服务，支持中英文客服，提供中美双号服务。</p>
<div style="background-color: #388e3c; color: #fff; text-shadow: 1px 1px 2px #000; border-radius: 6px; padding: 6px; margin-bottom: 10px;">✨ 产品亮点</div>
<p style="margin: 0 0 12px 0;">• 月租低至3美元，适合长期保号；<br />• 支持Wi-Fi通话和短信，适用于中国大陆使用；<br />• 提供中美双号服务，方便接收国内短信和电话；<br />• 支持eSIM转换，方便用户使用。</p>
<div style="background-color: #fbc02d; color: #fff; text-shadow: 1px 1px 2px #000; border-radius: 6px; padding: 6px; margin-bottom: 10px;">💳 卡内包含</div>
<p style="margin: 0 0 12px 0;">• 月租：3美元；<br />• 包含：30分钟通话（仅限美国、中美方向）和100条全球短信；<br />• 无数据流量，需另行购买流量包；<br />• 插卡后自动激活，首月免费，需在官网激活。</p>
<div style="background-color: #d32f2f; color: #fff; text-shadow: 1px 1px 2px #000; border-radius: 6px; padding: 6px; margin-bottom: 10px;">🔒 中国保号说明</div>
<p style="margin: 0 0 12px 0;">• 由于运营商不再对10美元月租以下的开通充值服务，因此市面上代充为5～7美元；<br />• 在中国大陆使用需开启Wi-Fi通话功能，支持接收短信和通话；<br />• 建议使用苹果手机，部分安卓手机可能不支持Wi-Fi通话。</p>
<div style="background-color: #0288d1; color: #fff; text-shadow: 1px 1px 2px #000; border-radius: 6px; padding: 6px; margin-bottom: 10px;">🌐 中国/美国漫游资费</div>
<p style="margin: 0 0 12px 0;"><strong>流量资费</strong><br />• 美国境内：无数据流量，需购买流量包（如5美元/500MB）；<br />• 中国大陆：需购买国际漫游流量包，55美元/200MB。<br /><strong>通话资费</strong><br />• 在中国大陆使用Wi-Fi通话，使用套餐内分钟数；<br />• 超出套餐后，需充值国际长途账户，费率请参考官网。<br /><strong>短信资费</strong><br />• 在中国大陆使用Wi-Fi通话，使用套餐内短信数；<br />• 超出套餐后，需充值国际长途账户，费率请参考官网。</p>
<div style="background-color: #7b1fa2; color: #fff; text-shadow: 1px 1px 2px #000; border-radius: 6px; padding: 6px; margin-bottom: 10px;">📝 实名登记要求</div>
<p style="margin: 0 0 12px 0;">• 购买美国号码无需实名登记；<br />• 开通中国虚拟号码需提供中国身份证明，月租1.99美元。</p>
<div style="background-color: #388e3c; color: #fff; text-shadow: 1px 1px 2px #000; border-radius: 6px; padding: 6px; margin-bottom: 10px;">🔄 充值及自助服务</div>
<p style="margin: 0 0 12px 0;">• 可通过卖家，渠道商或提供的其它方式充值；<br />• 支持套餐升级，升级后无法降回3美元套餐；<br />• 提供中文客服，支持7×24小时服务。</p>
<div style="background-color: #e53935; color: #fff; text-shadow: 1px 1px 2px #000; border-radius: 6px; padding: 6px; margin-bottom: 10px;">⚠️ 免责声明</div>
<p style="margin: 0 0 12px 0;">本信息仅供参考，实际资费和服务条款可能会有所变动，具体请以ENC Mobile官方网站公布为准。</p>
<div style="background-color: #00897b; color: #fff; text-shadow: 1px 1px 2px #000; border-radius: 6px; padding: 6px;">📢 转载说明</div>
<p style="margin: 0;">本文内容仅限于内部交流，如需转载请注明出处：store.qiuye.fun.com</p>
</div>
              </div>',-1,0),
(97,17,'加拿大','有效期30天',90.00,1,97,'取号129#续费38','','',-1,0),
(98,17,'澳大利亚Vodafone','有效期3个月',225.00,1,98,'包装带号码','/uploads/simcardhome/a983859dd41a3e561f4d93c76d9d5b0e.jpeg','<div class="row">
                <div style="border: 2px solid #666; border-radius: 16px; padding: 20px; background: none; max-width: 980px; margin: 0 auto;"><!-- 产品介绍 -->
<div style="background: #2c3e50; color: #fff; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">📡 产品介绍 — 澳大利亚 Vodafone 预付注册卡</div>
<div class="tm-card"><strong>Vodafone Australia 预付注册卡</strong> 是澳大利亚电信运营商 Vodafone 推出的预付费 SIM 服务。</div>
<div class="tm-card">该卡支持语音、短信与数据服务，灵活方便，适合短期旅行者或长期用户。</div>
<!-- 套餐详情 -->
<div style="background: #34495e; color: #fff; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">✨ 套餐详情</div>
<div class="tm-card">• 类型：预付费 SIM<br />• 有效期：实体 SIM 自购买起 最多 90 天 有效期<br />• 服务内容：付费语音通话、免费收短信、付费数据上网（套餐灵活可选）<br />• 可充值：支持官网、App 或零售点充值<br />• 网络制式：4G / 5G<br />• SIM 类型：Nano、Micro、Standard 三合一；支持 eSIM</div>
<!-- 激活流程 -->
<div style="background: #16a085; color: #fff; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">🔑 激活流程</div>
<div class="tm-card">1. 实体卡插入设备即可直接使用<br />2. 等待自动匹配网络服务商以便使用</div>
<!-- 使用说明 -->
<div style="background: #8e44ad; color: #fff; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">📱 使用说明</div>
<div class="tm-card">• 激活后即可享受语音、短信与数据服务<br />• 可随时充值延长使用时间<br />• 支持更换套餐，避免长期合约约束</div>
<!-- 注意事项 -->
<div style="background: #2980b9; color: #fff; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">📎 注意事项</div>
<div class="tm-card">• 本卡仅保证短信接收功能，其他功能需用户自行付费并测试<br />• 成品无需再激活，收到可直接使用，使用遵守运营商规则</div>
<!-- 免责声明 -->
<div style="background: #c0392b; color: #fff; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">⚠️ 免责声明</div>
<div class="tm-card">本文为整理版介绍，仅供阅读参考。实际套餐、资费与条款请以 <strong>Vodafone Australia 官网实时公告</strong> 说明为准。</div>
</div>
              </div>',-1,0),
(99,17,'摩洛哥Orange','',57.00,1,99,'本机号码查询拨#555#，回复1再回复2，需要2g基站','/uploads/simcardhome/6683b61d89d2105e7b26f179750cdaf1.jpeg','<div class="row">
                <p><img style="display: block; margin-left: auto; margin-right: auto;" src="https://upload.wikimedia.org/wikipedia/commons/thumb/c/c8/Orange_logo.svg/960px-Orange_logo.svg.png" alt="" width="200" height="200" /></p>
<div style="border: 2px solid #666; border-radius: 16px; padding: 20px; background: none; max-width: 980px; margin: 0 auto;"><!-- 1. 产品介绍 -->
<div style="background: #2c3e50; color: #fff; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">📡 产品介绍 &mdash; 法国 Orange 预付卡</div>
<div class="tm-card"><strong>Orange</strong> 是法国最大的电信运营商之一，前身为 France T&eacute;l&eacute;com，总部位于巴黎。Orange 在欧洲、非洲、中东等地区拥有广泛的网络覆盖和用户群体，提供移动通信、固定电话、宽带和电视服务。其预付卡（Mobicarte）以灵活、无合约、可自由充值著称，适合短期旅行或临时使用。<strong>法国 Orange 预付卡</strong> 提供法国本地号码，自带有效期最长 <strong>三个月</strong>。如需要具体功能需用户自费测试。</div>
<!-- 2. 套餐详情 -->
<div style="background: #34495e; color: #fff; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">✨ 套餐详情</div>
<div class="tm-card">&bull; 首月赠送：20GB 高速数据（先到先得，随时截止，不另行通知）<br />&bull; 有效期：三个月，自购买日起算<br />&bull; 覆盖地区：含中国<br />&bull; 话音/短信/上网：如需使用接收短信以外功能，建议用户自费测试<br />&bull; SIM 类型：Nano、Micro、Normal 三合一设计，适合各款手机。</div>
<!-- 3. 使用收费标准 -->
<div style="background: #16a085; color: #fff; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">💰 使用收费标准</div>
<div class="tm-card">&bull; 在法国：<br />&nbsp;&nbsp;◦ 本地通话：约 &euro;0.20/分钟<br />&nbsp;&nbsp;◦ 本地短信：约 &euro;0.10/条<br />&nbsp;&nbsp;◦ 数据：赠送 20GB&nbsp;<br /><br />&bull; 在中国：<br />&nbsp;&nbsp;◦ 漫游通话：约 &euro;1.50/分钟<br />&nbsp;&nbsp;◦ 漫游短信：约 &euro;0.30/条<br />&nbsp;&nbsp;◦ 漫游数据：约 &euro;0.05/MB，建议购买漫游数据包以降低费用。</div>
<!-- 4. 续费规则 -->
<div style="background: #8e44ad; color: #fff; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">🔄 续费规则</div>
<div class="tm-card">&bull; 卡有效期三个月，到期后需续费&nbsp;<br />&bull; 续期时长：每次充值最长可延期半年（180 日）<br />&bull; 续费后可继续使用语音、短信和数据服务（自费测试）。</div>
<!-- 5. 注意事项 -->
<div style="background: #2980b9; color: #fff; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">📎 注意事项</div>
<div class="tm-card">&bull; 除接收短信功能外需用户自费测试<br />&bull; 首月赠送的 20GB 数据为限时优惠，随时可能截止<br />&bull; 超过有效期或未续费，号码自动失效，无法恢复。</div>
<!-- 6. 免责声明 -->
<div style="background: #c0392b; color: #fff; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">⚠️ 免责声明</div>
<div class="tm-card">本文为整理版介绍，可能因时效问题包含错误。实际套餐、资费与条款还请以 <strong>Orange 法国官网公告</strong> 为准。</div>
</div>
              </div>',-1,0),
(100,17,'摩洛哥二次卡','',55.00,1,100,'10起发货','/uploads/simcardhome/6683b61d89d2105e7b26f179750cdaf1.jpeg','',-1,0),
(101,17,'西班牙Movistar','',105.00,1,101,'*133#查有效期','','',-1,0),
(102,17,'西班牙Lebara','',95.00,1,102,'卡板有号码','/uploads/simcardhome/aa1b7debb77c41040ec2c1e0ed084cb6.jpeg','',-1,0),
(103,17,'西班牙Masmovil','',105.00,1,103,'','','',-1,0),
(104,17,'西班牙Orange','',95.00,1,104,'','/uploads/simcardhome/83bc5bf87b37384c68d990605f7e0ea0.jpeg','<div class="row">
                <p><img style="display: block; margin-left: auto; margin-right: auto;" src="https://upload.wikimedia.org/wikipedia/commons/thumb/c/c8/Orange_logo.svg/960px-Orange_logo.svg.png" alt="" width="200" height="200" /></p>
<div style="border: 2px solid #666; border-radius: 16px; padding: 20px; background: none; max-width: 980px; margin: 0 auto;"><!-- 1. 产品介绍 -->
<div style="background: #2c3e50; color: #fff; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">📡 产品介绍 &mdash; 法国 Orange 预付卡</div>
<div class="tm-card"><strong>Orange</strong> 是法国最大的电信运营商之一，前身为 France T&eacute;l&eacute;com，总部位于巴黎。Orange 在欧洲、非洲、中东等地区拥有广泛的网络覆盖和用户群体，提供移动通信、固定电话、宽带和电视服务。其预付卡（Mobicarte）以灵活、无合约、可自由充值著称，适合短期旅行或临时使用。<strong>法国 Orange 预付卡</strong> 提供法国本地号码，自带有效期最长 <strong>三个月</strong>。如需要具体功能需用户自费测试。</div>
<!-- 2. 套餐详情 -->
<div style="background: #34495e; color: #fff; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">✨ 套餐详情</div>
<div class="tm-card">&bull; 首月赠送：20GB 高速数据（先到先得，随时截止，不另行通知）<br />&bull; 有效期：三个月，自购买日起算<br />&bull; 覆盖地区：含中国<br />&bull; 话音/短信/上网：如需使用接收短信以外功能，建议用户自费测试<br />&bull; SIM 类型：Nano、Micro、Normal 三合一设计，适合各款手机。</div>
<!-- 3. 使用收费标准 -->
<div style="background: #16a085; color: #fff; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">💰 使用收费标准</div>
<div class="tm-card">&bull; 在法国：<br />&nbsp;&nbsp;◦ 本地通话：约 &euro;0.20/分钟<br />&nbsp;&nbsp;◦ 本地短信：约 &euro;0.10/条<br />&nbsp;&nbsp;◦ 数据：赠送 20GB&nbsp;<br /><br />&bull; 在中国：<br />&nbsp;&nbsp;◦ 漫游通话：约 &euro;1.50/分钟<br />&nbsp;&nbsp;◦ 漫游短信：约 &euro;0.30/条<br />&nbsp;&nbsp;◦ 漫游数据：约 &euro;0.05/MB，建议购买漫游数据包以降低费用。</div>
<!-- 4. 续费规则 -->
<div style="background: #8e44ad; color: #fff; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">🔄 续费规则</div>
<div class="tm-card">&bull; 卡有效期三个月，到期后需续费&nbsp;<br />&bull; 续期时长：每次充值最长可延期半年（180 日）<br />&bull; 续费后可继续使用语音、短信和数据服务（自费测试）。</div>
<!-- 5. 注意事项 -->
<div style="background: #2980b9; color: #fff; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">📎 注意事项</div>
<div class="tm-card">&bull; 除接收短信功能外需用户自费测试<br />&bull; 首月赠送的 20GB 数据为限时优惠，随时可能截止<br />&bull; 超过有效期或未续费，号码自动失效，无法恢复。</div>
<!-- 6. 免责声明 -->
<div style="background: #c0392b; color: #fff; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">⚠️ 免责声明</div>
<div class="tm-card">本文为整理版介绍，可能因时效问题包含错误。实际套餐、资费与条款还请以 <strong>Orange 法国官网公告</strong> 为准。</div>
</div>
              </div>',-1,0),
(105,17,'泰国true 6gb','有效期10天',115.00,1,105,'日期123# 号码833#','/uploads/simcardhome/71dc5622395d34d21ae036bc926f8812.jpeg','<div class="row">
                <div style="border: 1px solid #ccc; border-radius: 12px; padding: 12px;">
<div style="background-color: #1976d2; color: #fff; text-shadow: 1px 1px 2px #000; border-radius: 6px; padding: 6px; margin-bottom: 10px;">📶 运营商介绍</div>
<p style="margin: 0 0 12px 0;">TrueMove H 隶属于 True Corporation，是泰国领先的 5G/4G 网络运营商，覆盖全国 77 省 700+ 区县。</p>
<div style="background-color: #388e3c; color: #fff; text-shadow: 1px 1px 2px #000; border-radius: 6px; padding: 6px; margin-bottom: 10px;">✨ 产品亮点</div>
<p style="margin: 0 0 12px 0;">• 支持 5G，4G，3G 网络服务<br />• 提供泰国本地号码</p>
<div style="background-color: #fbc02d; color: #fff; text-shadow: 1px 1px 2px #000; border-radius: 6px; padding: 6px; margin-bottom: 10px;">💳 卡内包含</div>
<p style="margin: 0 0 12px 0;">• 一个已激活的泰国本地号码（由于不激活无法使用，因此到手最多有效期在4～5个月左右）；<br />• 6GB/10天数据</p>
<div style="background-color: #d32f2f; color: #fff; text-shadow: 1px 1px 2px #000; border-radius: 6px; padding: 6px; margin-bottom: 10px;">🔒 保号指南</div>
<p style="margin: 0 0 12px 0;">• 已激活，收到使用，受运营商政策影响，可能无法续期；</p>
<div style="background-color: #0288d1; color: #fff; text-shadow: 1px 1px 2px #000; border-radius: 6px; padding: 6px; margin-bottom: 10px;">🌐 中国漫游资费</div>
<p style="margin: 0 0 12px 0;">• 6GB/10天（送完即止）</p>
<div style="background-color: #7b1fa2; color: #fff; text-shadow: 1px 1px 2px #000; border-radius: 6px; padding: 6px; margin-bottom: 10px;">📝 实名登记</div>
<p style="margin: 0 0 12px 0;">• 本店购买的暂无需您进行实名登记。</p>
<p style="margin: 0 0 12px 0;">• 泰国公民凭身份证登记；<br />• 外国游客凭护照至 TrueMove H 实体店或合作营业厅现场登记激活。</p>
<div style="background-color: #388e3c; color: #fff; text-shadow: 1px 1px 2px #000; border-radius: 6px; padding: 6px; margin-bottom: 10px;">🔄 充值与自助服务</div>
<p style="margin: 0 0 12px 0;">• 可通过 TrueMove H App、官网或拨 *833# 自助充值及订购增值包；<br />• 支持信用卡、电子钱包等多种支付方式，操作便捷。</p>
<div style="background-color: #e53935; color: #fff; text-shadow: 1px 1px 2px #000; border-radius: 6px; padding: 6px; margin-bottom: 10px;">⚠️ 免责声明</div>
<p style="margin: 0 0 12px 0;">本示例仅供参考，实际资费与服务以 TrueMove H 官方为准。如需进一步确认，可联系运营商客服。</p>
<div style="background-color: #00897b; color: #fff; text-shadow: 1px 1px 2px #000; border-radius: 6px; padding: 6px;">📢 转载说明</div>
<p style="margin: 0;">本文内容仅限于内部交流，如需转载请注明出处：store.qiuye.fun.com。</p>
</div>
              </div>',-1,0),
(106,17,'日本乐天','',180.00,1,106,'卡板带号码','/uploads/simcardhome/a177d749f4cf79a39dac5cb5ffcbfb15.jpeg','<div class="row">
                <div style="border: 1px solid #ccc; border-radius: 12px; padding: 12px;">
<div style="background-color: #1976d2; color: #fff; text-shadow: 1px 1px 2px #000; border-radius: 6px; padding: 6px; margin-bottom: 10px;">📶 运营商介绍</div>
<p style="margin: 0 0 12px 0;">Rakuten Mobile 是日本第四大移动网络运营商，拥有全国 5G/4G 自建网络，提供无合约预付费 SIM 卡服务。</p>
<div style="background-color: #388e3c; color: #fff; text-shadow: 1px 1px 2px #000; border-radius: 6px; padding: 6px; margin-bottom: 10px;">✨ 产品亮点</div>
<p style="margin: 0 0 12px 0;">• 多档数据包可选，覆盖短期与中长期需求；<br />• 支持 免费收短信与高速数据；<br />• 无合约月租。</p>
<div style="background-color: #fbc02d; color: #fff; text-shadow: 1px 1px 2px #000; border-radius: 6px; padding: 6px; margin-bottom: 10px;">💳 卡内包含</div>
<p style="margin: 0 0 12px 0;">• 半年无限数据，其中每月可享受 1GB 高速，其后速度将限速于 200kbps左右；<br />• 半年内可无限次接收短信，例如验证码等。</p>
<div style="background-color: #d32f2f; color: #fff; text-shadow: 1px 1px 2px #000; border-radius: 6px; padding: 6px; margin-bottom: 10px;">🔒 保号说明</div>
<p style="margin: 0 0 12px 0;">• 到期后可能受政策影响无法充值，逾期后必须重新购卡。</p>
<div style="background-color: #0288d1; color: #fff; text-shadow: 1px 1px 2px #000; border-radius: 6px; padding: 6px; margin-bottom: 10px;">🌐 漫游资费</div>
<p style="margin: 0 0 12px 0;">【流量资费】<br />• 中国漫游：每月 1GB 高速后限速至200Kbps左右。</p>
<p style="margin: 0 0 12px 0;"><span style="font-family: -apple-system, BlinkMacSystemFont, \'Segoe UI\', Roboto, Oxygen, Ubuntu, Cantarell, \'Open Sans\', \'Helvetica Neue\', sans-serif;">• </span>其他国家/地区：美国（夏威夷）、美国本土、加拿大、关岛、塞班岛、印度、东南亚、哈萨克、南韩、柬埔寨、新加坡、倡议、泰国、台湾、尼泊尔、孟加拉、巴基斯坦、菲律宾、越南、香港、澳门、马来西亚、罗马尼亚、寮国、冰岛、爱尔兰、阿塞拜疆、阿尔巴尼亚、安道尔、英国、义大利、乌克兰、乌兹别克、爱沙尼亚、奥地利、荷兰、赛普勒斯、希腊、克罗埃西亚、科索沃、直布罗陀、泽西岛、瑞士、瑞典、西班牙、斯洛伐克、斯洛维亚、塞尔维亚、捷克、 丹麦、德国、土耳其、挪威、匈牙利、芬兰、法罗群岛、法国、保加利亚、比利时、波士尼亚与赫塞哥维纳、波兰、葡萄牙、马尔他、蒙特内哥罗、拉脱维亚、立陶宛、列支敦斯登、罗马尼亚、卢森堡、俄罗斯、澳大利亚、新喀里多尼亚、纽西兰、法属彩虹尼里西亚（含大溪地）、阿拉伯联合大公国、以色列、阿曼、卡达、科威特、沙乌地阿拉伯、巴林、拉丁、阿根廷、乌拉圭、瓜地马拉、瓜德罗普、哥伦比亚、智利、巴拿马、巴西、法属圭亚那、秘鲁、马丁尼克、 墨西哥、阿尔及利亚、埃及、加纳、刚果民主共和国、坦尚尼亚、突尼西亚、南非、模里西斯、莫三比克、摩洛哥、留尼旺：同样为 每月 1GB 高速后限速至200Kbps左右。</p>
<p style="margin: 0 0 12px 0;"><br />【短信资费】<br />• 包括中国等其他国家/地区接收免费。</p>
<div style="background-color: #7b1fa2; color: #fff; text-shadow: 1px 1px 2px #000; border-radius: 6px; padding: 6px; margin-bottom: 10px;">📝 实名登记要求</div>
<p style="margin: 0 0 12px 0;">• 本店购买的目前无需登记，收到可直接使用！；<br /><span style="text-decoration: line-through;">• 日本居民可使用 My Number 或在官网验证；</span><br /><span style="text-decoration: line-through;">• 外国游客需提交护照信息及租住地址在线注册。</span></p>
<div style="background-color: #388e3c; color: #fff; text-shadow: 1px 1px 2px #000; border-radius: 6px; padding: 6px; margin-bottom: 10px;">🔄 充值及其他服务</div>
<p style="margin: 0 0 12px 0;">• 官方 App、官网、便利店充值码及在线续费；<br />• 支持信用卡、PayPay、LINE Pay 等多种支付；</p>
<div style="background-color: #e53935; color: #fff; text-shadow: 1px 1px 2px #000; border-radius: 6px; padding: 6px; margin-bottom: 10px;">⚠️ 免责声明</div>
<p style="margin: 0 0 12px 0;">本信息仅供参考，实际资费与服务以乐天移动官方公告及系统显示为准。</p>
<div style="background-color: #00897b; color: #fff; text-shadow: 1px 1px 2px #000; border-radius: 6px; padding: 6px;">📢 转载说明</div>
<p style="margin: 0;">本文内容仅限于内部交流，如需转载请注明出处：store.qiuye.fun.com</p>
</div>
              </div>',-1,0),
(107,17,'荷兰Lebara','',88.00,1,107,'包装带号码需充值5欧元','','',-1,0),
(108,17,'菲律宾tm','',60.00,1,108,'5张起发货','/uploads/simcardhome/46bf09eecdc21df45a5aa38a97f7c0af.png','<div class="row">
                <p><img style="display: block; margin-left: auto; margin-right: auto;" src="https://www.tmtambayan.ph/sites/tmtambayan.ph/files/2025-10/tm-crispy%20pata-portal-banner-d.jpg" alt="" width="1084" height="300" /></p>
<div style="border: 2px solid #666; border-radius: 16px; padding: 20px; font-family: \'Microsoft YaHei\',sans-serif; background: none;"><!-- 1. 运营商介绍 -->
<div style="background: #2c3e50; color: #fff; text-shadow: 1px 1px 2px #000; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">📡 运营商介绍</div>
<div class="tm-card">TM（Touch Mobile）是菲律宾 Globe Telecom 旗下的平价品牌，主打低成本预付卡服务，广受学生与大众用户欢迎。支持国际漫游，在中国可接入合作网络。</div>
<!-- 2. 产品亮点 -->
<div style="background: #34495e; color: #fff; text-shadow: 1px 1px 2px #000; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">✨ 产品亮点</div>
<div class="tm-card">• 资费低廉，适合长期保号与日常使用<br />• 可收短信验证码，适合跨境用户<br />• 提供数据、通话、短信服务<br />• 可通过 Globe/TM App 管理账户<br />• 充值方式灵活，便利店与电子钱包均可</div>
<!-- 3. 卡内包含 -->
<div style="background: #7f8c8d; color: #fff; text-shadow: 1px 1px 2px #000; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">💳 卡内包含</div>
<div class="tm-card">• 菲律宾号码（可收短信）<br />• 初始话费余额（依销售渠道）<br />• 支持数据、通话、短信漫游<br />• 可选 TM 本地套餐与国际漫游包</div>
<!-- 4. 在中国保号说明 -->
<div style="background: #16a085; color: #fff; text-shadow: 1px 1px 2px #000; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">🔒 在中国保号说明</div>
<div class="tm-card">• 在中国可免费接收短信，适合长期保号<br />• 建议每年充值一次以保持号码有效<br />• 无需额外月租，按充值周期延长有效期</div>
<!-- 5. 在中国与菲律宾资费 -->
<div style="background: #8e44ad; color: #fff; text-shadow: 1px 1px 2px #000; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">🌏 在中国与菲律宾资费</div>
<div class="tm-card">🇨🇳 中国漫游：<br />• 数据：比索40/100MB；或 比索200/2GB、比索400/4GB、比索1000/12GB、比索1200/20GB<br />• 通话：约 比索200/分钟（拨打或接听）<br />• 短信：比索10/条（至中国号码），比索12/条（至其他国家）<br /><br />🇵🇭 菲律宾本地：<br />• 数据：比索50/1GB，可选日/周/月套餐<br />• 通话：比索7.5/分钟（网内外一致）<br />• 短信：比索1/条（网内），比索2.5/条（网外）</div>
<!-- 6. 实名登记 -->
<div style="background: #d35400; color: #fff; text-shadow: 1px 1px 2px #000; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">📝 实名登记</div>
<div class="tm-card">在国内大陆接收短信暂时无需登记。购买 TM 预付卡需实名登记（护照或身份证），eSIM 亦需通过 Globe/TM App 完成身份认证。</div>
<!-- 7. 充值与自助服务 -->
<div style="background: #27ae60; color: #fff; text-shadow: 1px 1px 2px #000; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">💰 充值与自助服务</div>
<div class="tm-card">• 最低充值金额：比索20 起<br />• 充值方式：TM/Globe App、GCash、便利店<br />• 建议：每年充值一次以保持号码有效<br />• 查询余额与套餐：通过 TM/Globe App 或拨打 *143#</div>
<!-- 8. 免责声明 -->
<div style="background: #c0392b; color: #fff; text-shadow: 1px 1px 2px #000; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">⚠️ 免责声明</div>
<div class="tm-card">本介绍仅供参考，具体资费与条款以 TM 官方公告为准。所有数据优惠均以卡片有效期内使用为限。</div>
<!-- 9. 转载声明 -->
<div style="background: #7f8c8d; color: #fff; text-shadow: 1px 1px 2px #000; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">📄 转载声明</div>
<div class="tm-card">本文档为整理版介绍，转载请注明来源：TM/Globe Telecom 官方网站与用户手册。</div>
</div>
              </div>',-1,0),
(109,17,'菲律宾globe','',60.00,1,109,'5张起发货','/uploads/simcardhome/583a0f2bdb0c2163a703349c4e9fd41c.png','<div class="row">
                <div style="border: 2px solid #666; border-radius: 16px; padding: 20px; font-family: \'Microsoft YaHei\',sans-serif; background: none;"><!-- 1. 运营商介绍 -->
<div style="background: #2c3e50; color: #fff; text-shadow: 1px 1px 2px #000; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">📡 运营商介绍</div>
<div class="globe-card">Globe Telecom 是菲律宾主要电讯商之一，提供预付卡服务，支持国际漫游。在中国可自动接入合作网络（如中国联通），无需更换 SIM。</div>
<!-- 2. 产品亮点 -->
<div style="background: #34495e; color: #fff; text-shadow: 1px 1px 2px #000; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">✨ 产品亮点</div>
<div class="globe-card">&bull; 支持中国及菲律宾两地使用<br />&bull; 可收短信验证码，适合跨境用户<br />&bull; 提供数据、通话、短信漫游服务<br />&bull; 可通过 GlobeOne App 管理账户<br />&bull; 充值方式灵活，便利店与电子钱包均可</div>
<!-- 3. 卡内包含 -->
<div style="background: #7f8c8d; color: #fff; text-shadow: 1px 1px 2px #000; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">💳 卡内包含</div>
<div class="globe-card">&bull; 菲律宾号码（可收短信）<br />&bull; 初始话费余额（依销售渠道）<br />&bull; 支持数据、通话、短信漫游<br />&bull; 可选本地套餐与国际漫游包</div>
<!-- 4. 在中国保号说明 -->
<div style="background: #16a085; color: #fff; text-shadow: 1px 1px 2px #000; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">🔒 在中国保号说明</div>
<div class="globe-card">&bull; 在中国可免费接收短信，适合长期保号<br />&bull; 建议每年充值一次以保持号码有效<br />&bull; 无需额外月租，按充值周期延长有效期</div>
<!-- 5. 在中国与菲律宾资费 -->
<div style="background: #8e44ad; color: #fff; text-shadow: 1px 1px 2px #000; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">🌏 在中国与菲律宾资费</div>
<div class="globe-card">🇨🇳 中国漫游：<br />&bull; 数据：比索40/100MB；或 比索200/2GB、比索400/4GB、比索1000/12GB、比索1200/20GB<br />&bull; 通话：约 比索200/分钟（拨打或接听）<br />&bull; 短信：接收短信免费。比索10/条（至中国号码），比索12/条（至其他国家）<br /><br />🇵🇭 菲律宾本地：<br />&bull; 数据：比索50/1GB，可选日/周/月套餐<br />&bull; 通话：比索7.5/分钟（网内外一致）<br />&bull; 短信：比索1/条（网内），比索2.5/条（网外）</div>
<!-- 6. 实名登记 -->
<div style="background: #d35400; color: #fff; text-shadow: 1px 1px 2px #000; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">📝 实名登记</div>
<div class="globe-card">接收短信暂时无需登记，其他功能可能会根据要求需实名登记（护照或身份证），建议通过 GlobeOne App 完成身份认证。</div>
<!-- 7. 充值与自助服务 -->
<div style="background: #27ae60; color: #fff; text-shadow: 1px 1px 2px #000; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">💰 充值与自助服务</div>
<div class="globe-card">&bull; 最低充值金额：比索20 起<br />&bull; 充值方式：GlobeOne App、GCash、便利店<br />&bull; 建议：每年充值一次以保持号码有效<br />&bull; 查询余额与套餐：通过 GlobeOne App 或拨打 *143#</div>
<!-- 8. 免责声明 -->
<div style="background: #c0392b; color: #fff; text-shadow: 1px 1px 2px #000; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">⚠️ 免责声明</div>
<div class="globe-card">本介绍仅供参考，具体资费与条款以 Globe 官方公告为准。所有数据优惠均以卡片有效期内使用为限。</div>
<!-- 9. 转载声明 -->
<div style="background: #7f8c8d; color: #fff; text-shadow: 1px 1px 2px #000; padding: 8px 12px; border-radius: 8px; margin-bottom: 10px;">📄 转载声明</div>
<div class="globe-card">本文档为整理版介绍，转载请注明来源：Globe Telecom 官方网站与用户手册。</div>
</div>
              </div>',-1,0),
(110,14,'API美国','有效期30天',95.00,1,110,'','','',-1,0),
(111,14,'API香港','有效期6个月',85.00,1,111,'','','',-1,0),
(112,14,'API英国','有效期3个月',71.00,1,112,'','','',-1,0),
(113,14,'API英国','有效期6个月',90.00,1,113,'','','',-1,0),
(114,14,'API荷兰','有效期1个月',98.00,1,114,'','','',-1,0),
(115,14,'API加拿大','有效期30天',95.00,1,115,'','','',-1,0),
(116,14,'API印度尼西亚 6个月','6个月',85.00,1,116,'','','',-1,0);