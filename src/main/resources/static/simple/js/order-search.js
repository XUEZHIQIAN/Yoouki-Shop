(function () {
  var el = function (id) { return document.getElementById(id); };
  var els = {
    orderNoInput: el('orderNoInput'),
    phoneInput: el('phoneInput'),
    searchBtn: el('searchBtn'),
    searchError: el('searchError'),
    resultCard: el('resultCard'),
    rOrderNo: el('rOrderNo'),
    rProductName: el('rProductName'),
    rQuantity: el('rQuantity'),
    rCoupon: el('rCoupon'),
    rPrice: el('rPrice'),
    rPayMethod: el('rPayMethod'),
    rBuyerName: el('rBuyerName'),
    rBuyerAddress: el('rBuyerAddress'),
    rStatus: el('rStatus'),
    rCreateTime: el('rCreateTime'),
    trackingRow: el('trackingRow'),
    rTrackingNo: el('rTrackingNo'),
    trackingActions: el('trackingActions')
  };

  var statusLabel = { PENDING: '待付款', PAID: '已付款', CANCELLED: '已取消' };
  var statusColor = {
    PENDING: 'background:#fff8e6;color:#8a5a00;',
    PAID: 'background:#e6f7ee;color:#0a8a4a;',
    CANCELLED: 'background:#f4f4f5;color:#7b8291;'
  };

  function formatPrice(p) {
    var n = Number(p);
    return n % 1 === 0 ? n.toFixed(0) : n.toFixed(2);
  }

  function doSearch() {
    var orderNo = els.orderNoInput.value.trim();
    var phone = els.phoneInput.value.trim();
    els.searchError.hidden = true;
    els.resultCard.hidden = true;

    if (!orderNo || !phone) {
      els.searchError.textContent = '请填写订单号和手机号';
      els.searchError.hidden = false;
      return;
    }

    els.searchBtn.disabled = true;
    els.searchBtn.textContent = '查询中…';

    fetch('/api/orders/lookup', {
      method: 'POST',
      headers: { 'Content-Type': 'application/json' },
      body: JSON.stringify({ orderNo: orderNo, phone: phone })
    }).then(function (r) { return r.json(); }).then(function (res) {
      els.searchBtn.disabled = false;
      els.searchBtn.textContent = '🔍 查询订单';
      if (res.code !== 200) {
        els.searchError.textContent = res.message || '未查询到订单';
        els.searchError.hidden = false;
        return;
      }
      renderResult(res.data);
    }).catch(function () {
      els.searchBtn.disabled = false;
      els.searchBtn.textContent = '🔍 查询订单';
      els.searchError.textContent = '网络异常，请稍后重试';
      els.searchError.hidden = false;
    });
  }

  function renderResult(order) {
    els.rOrderNo.textContent = order.orderNo;
    els.rProductName.textContent = order.productName;
    els.rQuantity.textContent = 'x' + (order.quantity || 1);
    els.rCoupon.textContent = order.couponCode ? order.couponCode : '未使用';
    els.rPrice.textContent = '¥' + formatPrice(order.price);
    els.rPayMethod.textContent = order.payMethod === 'ALIPAY' ? '支付宝' : '微信支付';
    els.rBuyerName.textContent = order.buyerName || '-';
    els.rBuyerAddress.textContent = order.buyerAddress || '-';
    els.rStatus.textContent = statusLabel[order.payStatus] || order.payStatus;
    els.rStatus.setAttribute('style', statusColor[order.payStatus] || '');
    els.rCreateTime.textContent = (order.createTime || '').replace('T', ' ');
    // 物流信息
    if (order.trackingNo && order.trackingNo.trim()) {
      els.rTrackingNo.textContent = order.trackingNo;
      els.rTrackingNo.style.cursor = 'pointer';
      els.rTrackingNo.title = '点击复制';
      els.rTrackingNo.onclick = function () {
        copyToClipboard(order.trackingNo.trim());
        showToast('快递单号已复制');
      };
      var qbtn = document.getElementById('trackQueryBtn');
      if (qbtn) {
        qbtn.onclick = function () {
          window.open('https://www.kuaidi100.com/chaxun?nu=' + encodeURIComponent(order.trackingNo.trim()), '_blank');
        };
      }
      els.trackingRow.hidden = false;
      els.trackingActions.hidden = false;
    } else {
      els.trackingRow.hidden = true;
      els.trackingActions.hidden = true;
    }
    els.resultCard.hidden = false;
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

  function showToast(msg) {
    var toast = document.createElement('div');
    toast.textContent = msg;
    toast.style.cssText = 'position:fixed;top:20px;left:50%;transform:translateX(-50%);background:#0a8a4a;color:#fff;padding:10px 24px;border-radius:10px;font-size:14px;font-weight:600;z-index:9999;pointer-events:none;';
    document.body.appendChild(toast);
    setTimeout(function () { toast.remove(); }, 1500);
  }

  els.searchBtn.addEventListener('click', doSearch);
  els.phoneInput.addEventListener('keydown', function (e) { if (e.key === 'Enter') doSearch(); });
  els.orderNoInput.addEventListener('keydown', function (e) { if (e.key === 'Enter') doSearch(); });
})();
