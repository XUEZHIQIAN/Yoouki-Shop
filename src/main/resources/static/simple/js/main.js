(function () {
  var state = { groups: [], activeTab: 'all', keyword: '', selectedProduct: null, selectedMethod: null, notices: [], noticeIdx: 0 };
  var pollingTimer = null;

  var el = function (id) { return document.getElementById(id); };
  var els = {
    tabs: el('tabs'),
    loading: el('loading'),
    grid: el('productGrid'),
    modal: el('orderModal'),
    modalClose: el('modalClose'),
    modalProductName: el('modalProductName'),
    modalProductPrice: el('modalProductPrice'),
    modalImgWrap: el('modalImgWrap'),
    modalProductImg: el('modalProductImg'),
    qtyMinus: el('qtyMinus'),
    qtyPlus: el('qtyPlus'),
    qtyInput: el('qtyInput'),
    couponInput: el('couponInput'),
    buyerName: el('buyerName'),
    buyerPhone: el('buyerPhone'),
    buyerAddress: el('buyerAddress'),
    submitOrderBtn: el('submitOrderBtn'),
    stepForm: el('stepForm'),
    stepPay: el('stepPay'),
    payOrderNo: el('payOrderNo'),
    payAmount: el('payAmount'),
    discountNote: el('discountNote'),
    payQrImg: el('payQrImg'),
    qrFallback: el('qrFallback'),
    remarkValue: el('remarkValue'),
    backBtn: el('backBtn'),
    paidBtn: el('paidBtn'),
    stepWaiting: el('stepWaiting'),
    waitingOrderNo: el('waitingOrderNo'),
    waitingCopyToast: el('waitingCopyToast'),
    waitingStatus: el('waitingStatus'),
    manualCheckBtn: el('manualCheckBtn'),
    stepSuccess: el('stepSuccess'),
    successOrderNo: el('successOrderNo'),
    copyToast: el('copyToast'),
    closeSuccessBtn: el('closeSuccessBtn')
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

  function fetchProducts() {
    fetch('/api/products').then(function (r) { return r.json(); }).then(function (res) {
      if (res.code !== 200) throw new Error(res.message);
      state.groups = res.data || [];
      renderTabs();
      renderGrid();
    }).catch(function () {
      els.loading.textContent = '商品加载失败，请刷新重试';
    });
  }

  function renderTabs() {
    var html = '<button class="tab-btn active" data-id="all">全部</button>';
    state.groups.forEach(function (g) {
      html += '<button class="tab-btn" data-id="' + g.seriesId + '">' + escapeHtml(g.seriesName) + '</button>';
    });
    els.tabs.innerHTML = html;
    els.tabs.querySelectorAll('.tab-btn').forEach(function (btn) {
      btn.addEventListener('click', function () {
        els.tabs.querySelectorAll('.tab-btn').forEach(function (b) { b.classList.remove('active'); });
        btn.classList.add('active');
        state.activeTab = btn.getAttribute('data-id');
        renderGrid();
      });
    });
  }

  function allProducts() {
    var list = [];
    state.groups.forEach(function (g) {
      (g.products || []).forEach(function (p) {
        list.push(Object.assign({}, p, { seriesId: g.seriesId, seriesName: g.seriesName }));
      });
    });
    return list;
  }

  function matchKeyword(p) {
    if (!state.keyword) return true;
    var k = state.keyword.toLowerCase();
    return (p.name || '').toLowerCase().indexOf(k) >= 0 ||
           (p.spec || '').toLowerCase().indexOf(k) >= 0 ||
           (p.seriesName || '').toLowerCase().indexOf(k) >= 0;
  }

  function renderGrid() {
    els.loading.hidden = true;
    var list = allProducts().filter(function (p) {
      return (state.activeTab === 'all' || String(p.seriesId) === String(state.activeTab)) && matchKeyword(p);
    });

    els.grid.innerHTML = list.map(function (p) {
      var soldOut = p.status !== 1 || (p.stock != null && p.stock === 0);
      return (
        '<div class="product-card' + (soldOut ? ' sold-out' : '') + '" data-id="' + p.id + '">' +
          (p.imageUrl ? '<div class="card-img-wrap"><img src="' + escapeHtml(p.imageUrl) + '" alt="' + escapeHtml(p.name) + '"></div>' : '') +
          '<span class="card-series-tag">' + escapeHtml(p.seriesName) + '</span>' +
          '<div class="card-name">' + escapeHtml(p.name) + '</div>' +
          '<div class="card-spec">' + escapeHtml(p.spec || '') + '</div>' +
          (p.salesCount > 0 ? '<div class="card-sales">已售 ' + p.salesCount + ' 件</div>' : '') +
          '<div class="card-bottom">' +
            '<div class="card-price">' + (soldOut ? '售罄' : '¥' + formatPrice(p.price)) + '</div>' +
            '<button class="buy-btn" ' + (soldOut ? 'disabled' : '') + '>' + (soldOut ? '售罄' : '立即购买') + '</button>' +
          '</div>' +
        '</div>'
      );
    }).join('');

    els.grid.querySelectorAll('.product-card:not(.sold-out)').forEach(function (card) {
      card.querySelector('.buy-btn').addEventListener('click', function () {
        var id = Number(card.getAttribute('data-id'));
        var product = list.filter(function (p) { return p.id === id; })[0];
        if (product) openModal(product);
      });
    });
  }

  function openModal(product) {
    state.selectedProduct = product;
    state.selectedMethod = null;
    els.modalProductName.textContent = product.name + (product.spec ? '  ·  ' + product.spec : '');
    els.modalProductPrice.textContent = '¥' + formatPrice(product.price);
    if (product.imageUrl) {
      els.modalImgWrap.innerHTML = '<img src="' + escapeHtml(product.imageUrl) + '" alt="' + escapeHtml(product.name) + '" style="display:block;width:100%;max-height:160px;object-fit:cover;">';
      els.modalImgWrap.hidden = false;
    } else {
      els.modalImgWrap.hidden = true;
    }
    els.qtyInput.value = 1;
    els.couponInput.value = '';
    els.buyerName.value = '';
    els.buyerPhone.value = '';
    els.buyerAddress.value = '';
    document.querySelectorAll('.pay-btn').forEach(function (b) { b.classList.remove('active'); });
    els.stepForm.hidden = false;
    els.stepPay.hidden = true;
    els.modal.hidden = false;
    updatePriceDisplay();
  }

  function closeModal() { els.modal.hidden = true; }
  if (els.modalClose) els.modalClose.addEventListener('click', closeModal);
  els.modal.addEventListener('click', function (e) { if (e.target === els.modal) closeModal(); });

  function currentQty() {
    var n = parseInt(els.qtyInput.value, 10);
    if (!n || n < 1) n = 1;
    if (n > 999) n = 999;
    return n;
  }

  function updatePriceDisplay() {
    if (!state.selectedProduct) return;
    var total = Number(state.selectedProduct.price) * currentQty();
    els.modalProductPrice.textContent = '¥' + formatPrice(total) + (currentQty() > 1 ? ' （' + currentQty() + ' 份）' : '');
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

  els.submitOrderBtn.addEventListener('click', function () {
    var name = els.buyerName.value.trim();
    var phone = els.buyerPhone.value.trim();
    var address = els.buyerAddress.value.trim();

    if (!name) { alert('请填写收货人姓名'); return; }
    if (!phone) { alert('请填写手机号'); return; }
    if (!address) { alert('请填写详细收货地址'); return; }
    if (!state.selectedMethod) { alert('请选择支付方式'); return; }

    els.submitOrderBtn.disabled = true;
    els.submitOrderBtn.textContent = '提交中…';

    fetch('/api/orders', {
      method: 'POST',
      headers: { 'Content-Type': 'application/json' },
      body: JSON.stringify({
        productId: state.selectedProduct.id,
        payMethod: state.selectedMethod,
        quantity: currentQty(),
        couponCode: els.couponInput.value,
        buyerName: name,
        buyerPhone: phone,
        buyerAddress: address
      })
    }).then(function (r) { return r.json(); }).then(function (res) {
      els.submitOrderBtn.disabled = false;
      els.submitOrderBtn.textContent = '下一步，去支付';
      if (res.code !== 200) { alert(res.message || '下单失败'); return; }
      showPayStep(res.data);
    }).catch(function () {
      els.submitOrderBtn.disabled = false;
      els.submitOrderBtn.textContent = '下一步，去支付';
      alert('网络异常，请稍后重试');
    });
  });

  function showPayStep(order) {
    els.stepForm.hidden = true;
    els.stepPay.hidden = false;
    els.payOrderNo.textContent = order.orderNo;
    els.payAmount.textContent = '¥' + formatPrice(order.price) + (order.quantity > 1 ? '（x' + order.quantity + '）' : '');
    els.remarkValue.textContent = order.remarkTip || '';

    if (order.discountAmount && Number(order.discountAmount) > 0) {
      els.discountNote.textContent = '优惠码 ' + order.couponCode + ' 已生效，减 ¥' + formatPrice(order.discountAmount);
      els.discountNote.hidden = false;
    } else {
      els.discountNote.hidden = true;
    }

    if (order.qrUrl) {
      els.payQrImg.src = order.qrUrl;
      els.payQrImg.hidden = false;
      els.qrFallback.hidden = true;
    } else {
      els.payQrImg.hidden = true;
      els.qrFallback.hidden = false;
    }
  }

  els.backBtn.addEventListener('click', function () {
    els.stepPay.hidden = true;
    els.stepForm.hidden = false;
  });

  // 我已完成支付 → 进入等待确认页面
  els.paidBtn.addEventListener('click', function () {
    els.stepPay.hidden = true;
    els.stepWaiting.hidden = false;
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
            els.stepWaiting.hidden = true;
            els.stepSuccess.hidden = false;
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

  // 关闭成功页
  els.closeSuccessBtn.addEventListener('click', function () {
    stopPolling();
    els.modal.hidden = true;
    els.stepSuccess.hidden = true;
    els.stepWaiting.hidden = true;
    els.stepForm.hidden = false;
  });

  // 搜索
  var searchInput = document.getElementById('simpleSearchInput');
  if (searchInput) {
    searchInput.addEventListener('input', function () {
      state.keyword = searchInput.value.trim();
      renderGrid();
    });
  }

  // 公告轮播
  function fetchNotices() {
    fetch('/api/notices').then(function (r) { return r.json(); }).then(function (res) {
      if (res.code !== 200) return;
      state.notices = res.data || [];
      var bar = document.getElementById('simpleNoticeBar');
      var item = document.getElementById('simpleNoticeItem');
      if (!state.notices.length || !bar || !item) return;
      bar.hidden = false;
      var show = function (idx) {
        state.noticeIdx = idx;
        item.textContent = state.notices[idx].title;
      };
      show(0);
      if (state.notices.length > 1) {
        setInterval(function () { show((state.noticeIdx + 1) % state.notices.length); }, 5000);
      }
    }).catch(function () {});
  }

  fetchNotices();
  fetchProducts();
})();
