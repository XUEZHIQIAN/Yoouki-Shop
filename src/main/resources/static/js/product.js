(function () {
  var state = {
    product: null,
    selectedMethod: null,
    whatsapp: ''
  };

  var pollingTimer = null;

  var el = function (id) { return document.getElementById(id); };
  var els = {
    loading: el('loading'),
    detailLayout: el('detailLayout'),
    detailSeries: el('detailSeries'),
    detailName: el('detailName'),
    detailProductName: el('detailProductName'),
    detailSpec: el('detailSpec'),
    detailContent: el('detailContent'),
    detailImages: el('detailImages'),
    orderPrice: el('orderPrice'),
    qtyMinus: el('qtyMinus'),
    qtyPlus: el('qtyPlus'),
    qtyInput: el('qtyInput'),
    buyerNameInput: el('buyerNameInput'),
    buyerPhoneInput: el('buyerPhoneInput'),
    buyerAddressInput: el('buyerAddressInput'),
    couponInput: el('couponInput'),
    confirmOrderBtn: el('confirmOrderBtn'),
    detailPayStep: el('detailPayStep'),
    payCloseBtn: el('payCloseBtn'),
    payOrderNo: el('payOrderNo'),
    payAmount: el('payAmount'),
    payQrImg: el('payQrImg'),
    qrFallback: el('qrFallback'),
    payWhatsappBtn: el('payWhatsappBtn'),
    paidBtn: el('paidBtn'),
    detailWaitingStep: el('detailWaitingStep'),
    waitingOrderNo: el('waitingOrderNo'),
    waitingCopyToast: el('waitingCopyToast'),
    waitingStatus: el('waitingStatus'),
    manualCheckBtn: el('manualCheckBtn'),
    detailSuccessStep: el('detailSuccessStep'),
    successOrderNo: el('successOrderNo'),
    copyToast: el('copyToast'),
    whatsappLink: el('whatsappLink'),
    whatsappLinkFooter: el('whatsappLinkFooter')
  };

  function escapeHtml(str) {
    return String(str == null ? '' : str).replace(/[&<>"']/g, function (c) {
      return { '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;', "'": '&#39;' }[c];
    });
  }

  function formatPrice(p) {
    var n = Number(p);
    return n % 1 === 0 ? n.toFixed(0) : n.toFixed(2);
  }

  function getProductId() {
    var params = new URLSearchParams(window.location.search);
    return params.get('id');
  }

  function fetchContact() {
    fetch('/api/contact').then(function (r) { return r.json(); }).then(function (res) {
      if (res.code === 200 && res.data) {
        state.whatsapp = res.data.whatsapp || '';
        var waUrl = whatsappUrl(state.whatsapp, '你好，我想咨询流量卡套餐');
        els.whatsappLink.href = waUrl;
        els.whatsappLinkFooter.href = waUrl;
      }
    }).catch(function () {});
  }

  function whatsappUrl(number, text) {
    var digits = (number || '').replace(/[^\d+]/g, '').replace('+', '');
    var url = 'https://wa.me/' + digits;
    if (text) url += '?text=' + encodeURIComponent(text);
    return url;
  }

  function fetchProduct() {
    var id = getProductId();
    if (!id) {
      els.loading.textContent = '商品ID缺失，请从首页进入';
      return;
    }

    fetch('/api/products/' + id).then(function (r) { return r.json(); }).then(function (res) {
      if (res.code !== 200) {
        els.loading.textContent = res.message || '商品加载失败';
        return;
      }
      state.product = res.data;
      render();
    }).catch(function () {
      els.loading.textContent = '网络异常，请稍后重试';
    });
  }

  function render() {
    var p = state.product;
    document.title = (p.name || '商品详情') + ' · Yoouki 通信卡商城';

    els.detailSeries.textContent = p.seriesName || '分类';
    els.detailName.textContent = p.name || '';
    els.detailProductName.textContent = p.name + (p.spec ? '  ·  ' + p.spec : '');
    els.detailSpec.textContent = (p.spec || '') + (p.salesCount > 0 ? '  ·  已售 ' + p.salesCount + ' 件' : '');

    // 商品详情内容
    if (p.detail && p.detail.trim()) {
      els.detailContent.innerHTML = p.detail;
    } else if (p.remark) {
      els.detailContent.innerHTML = '<p style="color:var(--muted);line-height:1.8;font-size:14px;">' + escapeHtml(p.remark) + '</p>';
    } else {
      els.detailContent.innerHTML = '<p style="color:var(--muted);font-size:14px;">暂无详细说明</p>';
    }

    // 商品图片（主图 + 附加相册）
    var urls = [];
    if (p.imageUrl) urls.push(p.imageUrl);
    if (p.images) { try { urls = urls.concat(JSON.parse(p.images)); } catch (e) {} }
    var imgHtml = urls.map(function (u) {
      return '<div class="detail-img-item"><img src="' + escapeHtml(u) + '" alt="' + escapeHtml(p.name) + '" loading="lazy"></div>';
    }).join('');
    els.detailImages.innerHTML = imgHtml;

    // 价格（含限时折扣）
    updatePriceDisplay();
    initTools();

    els.loading.hidden = true;
    els.detailLayout.hidden = false;
  }

  function currentQty() {
    var n = parseInt(els.qtyInput.value, 10);
    if (!n || n < 1) n = 1;
    if (n > 999) n = 999;
    return n;
  }

  function updatePriceDisplay() {
    if (!state.product) return;
    var p = state.product;
    var now = new Date();
    var onSale = p.salePrice != null && (!p.saleStart || now >= new Date(p.saleStart)) && (!p.saleEnd || now <= new Date(p.saleEnd));
    var unit = onSale ? p.salePrice : p.price;
    var total = Number(unit) * currentQty();
    els.orderPrice.textContent = '¥' + formatPrice(total) + (currentQty() > 1 ? ' （' + currentQty() + ' 份）' : '') + (onSale ? '  🏷限时' : '');
  }

  // 收藏 / 分享 / 二维码 / 最近浏览
  function initTools() {
    var p = state.product;
    try {
      var recent = JSON.parse(localStorage.getItem('yk_recent') || '[]').filter(function (x) { return x !== p.id; });
      recent.unshift(p.id);
      localStorage.setItem('yk_recent', JSON.stringify(recent.slice(0, 12)));
    } catch (e) {}
    var favs = [];
    try { favs = JSON.parse(localStorage.getItem('yk_favs') || '[]'); } catch (e) {}
    var favBtn = document.getElementById('favBtn');
    var isFav = favs.indexOf(p.id) >= 0;
    favBtn.textContent = isFav ? '♥ 已收藏' : '♡ 收藏';
    favBtn.classList.toggle('active', isFav);
    favBtn.onclick = function () {
      var l = [];
      try { l = JSON.parse(localStorage.getItem('yk_favs') || '[]'); } catch (e) {}
      var i = l.indexOf(p.id);
      if (i >= 0) l.splice(i, 1); else l.push(p.id);
      localStorage.setItem('yk_favs', JSON.stringify(l));
      var on = i < 0;
      favBtn.textContent = on ? '♥ 已收藏' : '♡ 收藏';
      favBtn.classList.toggle('active', on);
    };
    var link = location.origin + '/product.html?id=' + p.id;
    document.getElementById('shareCopyBtn').onclick = function () {
      copyToClipboard(link);
      alert('链接已复制');
    };
    document.getElementById('shareCouponBtn').onclick = function () {
      copyToClipboard(link + '?coupon=SIMSIM2026');
      alert('带优惠码链接已复制');
    };
    var msg = '推荐商品：' + p.name + ' ' + link;
    document.getElementById('shareWaBtn').href = 'https://wa.me/?text=' + encodeURIComponent(msg);
    document.getElementById('shareTgBtn').href = 'https://t.me/share/url?url=' + encodeURIComponent(link) + '&text=' + encodeURIComponent(p.name);
    var qr = document.getElementById('detailQr');
    document.getElementById('qrToggleBtn').onclick = function () {
      if (qr.hidden) { qr.src = '/api/products/' + p.id + '/qr'; qr.hidden = false; }
      else qr.hidden = true;
    };
    // 优惠码预填
    var c = new URLSearchParams(location.search).get('coupon');
    if (c && els.couponInput) els.couponInput.value = c;
  }

  els.qtyMinus.addEventListener('click', function () {
    els.qtyInput.value = Math.max(1, currentQty() - 1);
    updatePriceDisplay();
  });
  els.qtyPlus.addEventListener('click', function () {
    els.qtyInput.value = Math.min(999, currentQty() + 1);
    updatePriceDisplay();
  });
  els.qtyInput.addEventListener('input', updatePriceDisplay);

  document.querySelectorAll('.pay-btn').forEach(function (btn) {
    btn.addEventListener('click', function () {
      document.querySelectorAll('.pay-btn').forEach(function (b) { b.classList.remove('active'); });
      btn.classList.add('active');
      state.selectedMethod = btn.getAttribute('data-method');
    });
  });

  els.confirmOrderBtn.addEventListener('click', function () {
    if (!state.product) return;
    if (!state.selectedMethod) { alert('请选择支付方式'); return; }
    var name = els.buyerNameInput.value.trim();
    var phone = els.buyerPhoneInput.value.trim();
    var address = els.buyerAddressInput.value.trim();
    if (!name) { alert('请填写收货人姓名'); return; }
    if (!phone) { alert('请填写手机号'); return; }
    if (!address) { alert('请填写详细收货地址'); return; }

    els.confirmOrderBtn.disabled = true;
    els.confirmOrderBtn.textContent = '提交中…';

    fetch('/api/orders', {
      method: 'POST',
      headers: { 'Content-Type': 'application/json' },
      body: JSON.stringify({
        productId: state.product.id,
        payMethod: state.selectedMethod,
        quantity: currentQty(),
        couponCode: els.couponInput.value,
        buyerName: name,
        buyerPhone: phone,
        buyerAddress: address
      })
    }).then(function (r) { return r.json(); }).then(function (res) {
      els.confirmOrderBtn.disabled = false;
      els.confirmOrderBtn.textContent = '立即下单';
      if (res.code !== 200) { alert(res.message || '下单失败'); return; }
      showPayStep(res.data);
    }).catch(function () {
      els.confirmOrderBtn.disabled = false;
      els.confirmOrderBtn.textContent = '立即下单';
      alert('网络异常，请稍后重试');
    });
  });

  function showPayStep(order) {
    els.detailLayout.hidden = true;
    els.detailPayStep.hidden = false;
    els.payOrderNo.textContent = order.orderNo;
    var priceText = '¥' + formatPrice(order.price);
    if (order.discountAmount && Number(order.discountAmount) > 0) {
      priceText += '（优惠码 ' + order.couponCode + ' 已减 ¥' + formatPrice(order.discountAmount) + '）';
    }
    els.payAmount.textContent = priceText;

    if (order.qrUrl) {
      els.payQrImg.src = order.qrUrl;
      els.payQrImg.hidden = false;
      els.qrFallback.hidden = true;
    } else {
      els.payQrImg.hidden = true;
      els.qrFallback.hidden = false;
    }

    var msg = '你好，我已完成付款\n订单号：' + order.orderNo + '\n商品：' + order.productName + '（x' + order.quantity + '）\n金额：¥' + formatPrice(order.price) + '\n付款方式：' + (order.payMethod === 'ALIPAY' ? '支付宝' : '微信') + '\n（请附上付款截图）';
    var digits = (order.whatsapp || state.whatsapp || '').replace(/[^\d+]/g, '').replace('+', '');
    els.payWhatsappBtn.href = 'https://wa.me/' + digits + '?text=' + encodeURIComponent(msg);
  }

  els.payCloseBtn.addEventListener('click', function () {
    els.detailPayStep.hidden = true;
    els.detailLayout.hidden = false;
  });

  // 我已完成支付 → 进入等待确认页面
  els.paidBtn.addEventListener('click', function () {
    els.detailPayStep.hidden = true;
    els.detailWaitingStep.hidden = false;
    var orderNo = els.payOrderNo.textContent;
    els.waitingOrderNo.textContent = orderNo;
    startPolling(orderNo);
  });

  // 订单号点击复制
  els.waitingOrderNo.addEventListener('click', function () {
    var text = els.waitingOrderNo.textContent;
    if (!text) return;
    copyToClipboard(text);
    els.waitingCopyToast.hidden = false;
    setTimeout(function () { els.waitingCopyToast.hidden = true; }, 2000);
  });

  // 手动查询
  els.manualCheckBtn.addEventListener('click', function () {
    checkOrderStatus(els.payOrderNo.textContent);
  });

  function startPolling(orderNo) {
    if (pollingTimer) clearInterval(pollingTimer);
    els.waitingStatus.textContent = '🔄 自动检测中，请稍候…';
    els.waitingStatus.style.color = 'var(--accent)';
    pollingTimer = setInterval(function () {
      checkOrderStatus(orderNo);
    }, 3000);
  }

  function stopPolling() {
    if (pollingTimer) {
      clearInterval(pollingTimer);
      pollingTimer = null;
    }
  }

  function checkOrderStatus(orderNo) {
    fetch('/api/orders/status?orderNo=' + encodeURIComponent(orderNo))
      .then(function (r) { return r.json(); })
      .then(function (res) {
        if (res.code !== 200) return;
        var status = res.data.payStatus;
        if (status === 'PAID') {
          stopPolling();
          els.waitingStatus.textContent = '✅ 支付成功！';
          els.waitingStatus.style.color = '#0a8a4a';
          setTimeout(function () {
            els.detailWaitingStep.hidden = true;
            els.detailSuccessStep.hidden = false;
            els.successOrderNo.textContent = orderNo;
          }, 1000);
        } else if (status === 'CANCELLED') {
          stopPolling();
          els.waitingStatus.textContent = '❌ 订单已取消';
          els.waitingStatus.style.color = '#c0392b';
        }
      })
      .catch(function () {});
  }

  function copyToClipboard(text) {
    if (navigator.clipboard) {
      navigator.clipboard.writeText(text);
    } else {
      var ta = document.createElement('textarea');
      ta.value = text;
      document.body.appendChild(ta);
      ta.select();
      document.execCommand('copy');
      document.body.removeChild(ta);
    }
  }

  // 成功页订单号复制
  els.successOrderNo.addEventListener('click', function () {
    var text = els.successOrderNo.textContent;
    if (!text) return;
    copyToClipboard(text);
    els.copyToast.hidden = false;
    setTimeout(function () { els.copyToast.hidden = true; }, 2000);
  });

  fetchContact();
  fetchProduct();
})();
