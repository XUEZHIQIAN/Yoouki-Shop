(function () {
  var state = {
    groups: [],
    activeCat: 'all',
    view: '',
    keyword: '',
    whatsapp: '',
    telegram: '',
    selectedProduct: null,
    selectedMethod: null,
    notices: [],
    noticeIdx: 0
  };

  var pollingTimer = null;
  var noticeTimer = null;

  var el = function (id) { return document.getElementById(id); };
  var els = {
    noticeBar: el('noticeBar'),
    noticeItem: el('noticeItem'),
    searchInput: el('searchInput'),
    sideCats: el('sideCats'),
    catalogBody: el('catalogBody'),
    loading: el('loading'),
    whatsappLink: el('whatsappLink'),
    whatsappLinkFooter: el('whatsappLinkFooter'),
    telegramLink: el('telegramLink'),
    telegramLinkFooter: el('telegramLinkFooter'),
    modal: el('orderModal'),
    stepSelect: el('modalStepSelect'),
    stepPay: el('modalStepPay'),
    modalProductName: el('modalProductName'),
    modalProductPrice: el('modalProductPrice'),
    modalImgWrap: el('modalImgWrap'),
    modalProductImg: el('modalProductImg'),
    qtyMinus: el('qtyMinus'),
    qtyPlus: el('qtyPlus'),
    qtyInput: el('qtyInput'),
    buyerNameInput: el('buyerNameInput'),
    buyerPhoneInput: el('buyerPhoneInput'),
    buyerAddressInput: el('buyerAddressInput'),
    couponInput: el('couponInput'),
    contactInput: el('contactInput'),
    confirmOrderBtn: el('confirmOrderBtn'),
    payOrderNo: el('payOrderNo'),
    payAmount: el('payAmount'),
    payQrImg: el('payQrImg'),
    qrFallback: el('qrFallback'),
    payWhatsappBtn: el('payWhatsappBtn'),
    paidBtn: el('paidBtn'),
    stepWaiting: el('modalStepWaiting'),
    waitingOrderNo: el('waitingOrderNo'),
    waitingCopyToast: el('waitingCopyToast'),
    waitingStatus: el('waitingStatus'),
    manualCheckBtn: el('manualCheckBtn'),
    stepSuccess: el('modalStepSuccess'),
    successOrderNo: el('successOrderNo'),
    copyToast: el('copyToast'),
    closeModalBtn: el('closeModalBtn')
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
  function whatsappUrl(number, text) {
    var digits = (number || '').replace(/[^\d+]/g, '').replace('+', '');
    var url = 'https://wa.me/' + digits;
    if (text) url += '?text=' + encodeURIComponent(text);
    return url;
  }

  function fetchContact() {
    fetch('/api/contact').then(function (r) { return r.json(); }).then(function (res) {
      if (res.code === 200 && res.data) {
        state.whatsapp = res.data.whatsapp || '';
        state.telegram = res.data.telegram || '';
        var waUrl = whatsappUrl(state.whatsapp, '你好，我想咨询流量卡套餐');
        els.whatsappLink.href = waUrl;
        els.whatsappLinkFooter.href = waUrl;
        var tg = state.telegram.replace('@', '').trim();
        if (tg) {
          els.telegramLink.href = 'https://t.me/' + tg;
          els.telegramLinkFooter.href = 'https://t.me/' + tg;
        }
      }
    }).catch(function () {});
  }

  function fetchNotices() {
    fetch('/api/notices').then(function (r) { return r.json(); }).then(function (res) {
      if (res.code !== 200) return;
      state.notices = res.data || [];
      if (state.notices.length) {
        els.noticeBar.hidden = false;
        showNotice(0);
        if (state.notices.length > 1) {
          noticeTimer = setInterval(function () {
            showNotice((state.noticeIdx + 1) % state.notices.length);
          }, 5000);
        }
      }
    }).catch(function () {});
  }

  function showNotice(idx) {
    state.noticeIdx = idx;
    var n = state.notices[idx];
    els.noticeItem.classList.remove('fade-in');
    // force reflow to restart animation
    void els.noticeItem.offsetWidth;
    els.noticeItem.textContent = n.title;
    els.noticeItem.classList.add('fade-in');
  }

  function fetchProducts() {
    fetch('/api/products').then(function (r) { return r.json(); }).then(function (res) {
      if (res.code !== 200) throw new Error(res.message);
      state.groups = res.data || [];
      if (state.activeCat === 'all' || state.activeCat == null) {
        state.activeCat = state.groups.length ? state.groups[0].seriesId : 'all';
      }
      renderCats();
      renderViewTabs();
      renderCatalog();
    }).catch(function (e) {
      els.loading.textContent = '商品加载失败，请刷新重试';
      console.error(e);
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

  function renderCats() {
    var html = '';
    state.groups.forEach(function (g) {
      html += '<button class="cat-btn' + (!state.view && String(state.activeCat) === String(g.seriesId) ? ' active' : '') + '" data-id="' + g.seriesId + '">' + escapeHtml(g.seriesName) + '</button>';
    });
    els.sideCats.innerHTML = html;
    els.sideCats.querySelectorAll('.cat-btn').forEach(function (btn) {
      btn.addEventListener('click', function () {
        state.activeCat = btn.getAttribute('data-id');
        state.view = '';
        renderCats(); renderViewTabs(); renderCatalog();
      });
    });
  }

  function renderViewTabs() {
    document.querySelectorAll('.view-tab').forEach(function (b) {
      b.classList.toggle('active', b.getAttribute('data-view') === state.view);
    });
  }

  function matchKeyword(p) {
    if (!state.keyword) return true;
    var k = state.keyword.toLowerCase();
    return (p.name || '').toLowerCase().indexOf(k) >= 0 ||
           (p.spec || '').toLowerCase().indexOf(k) >= 0 ||
           (p.remark || '').toLowerCase().indexOf(k) >= 0 ||
           (p.seriesName || '').toLowerCase().indexOf(k) >= 0;
  }

  function cardHtml(p) {
    var soldOut = p.status !== 1 || (p.stock != null && p.stock === 0);
    var img = p.imageUrl
      ? '<div class="card-img-wrap"><img src="' + escapeHtml(p.imageUrl) + '" alt="' + escapeHtml(p.name) + '" loading="lazy"></div>'
      : '<div class="card-img-wrap card-img-placeholder">' + escapeHtml(p.name ? p.name.charAt(0) : '?') + '</div>';
    var badges = (p.isHot ? '<span class="card-badge hot">热卖</span>' : '') + (p.isRecommend ? '<span class="card-badge rec">推荐</span>' : '');
    var onSale = p.salePrice != null && inSaleWindow(p);
    var priceHtml = soldOut ? '售罄'
      : (onSale ? '¥' + formatPrice(p.salePrice) + ' <s>¥' + formatPrice(p.price) + '</s>' : '¥' + formatPrice(p.price));
    var fav = isFav(p.id);
    return (
      '<div class="product-card' + (soldOut ? ' sold-out' : '') + '" data-id="' + p.id + '">' +
        img + badges +
        '<button class="fav-btn' + (fav ? ' active' : '') + '" data-fav="' + p.id + '" title="收藏">' + (fav ? '♥' : '♡') + '</button>' +
        '<div class="card-name">' + escapeHtml(p.name) + '</div>' +
        '<div class="card-spec">' + escapeHtml(p.spec || '') + '</div>' +
        (p.salesCount > 0 ? '<div class="card-sales">已售 ' + p.salesCount + ' 件</div>' : '') +
        '<div class="card-bottom">' +
          '<div class="card-price">' + priceHtml + '</div>' +
          '<button class="buy-btn" ' + (soldOut ? 'disabled' : '') + '>' + (soldOut ? '售罄' : '购买') + '</button>' +
        '</div>' +
      '</div>'
    );
  }

  function inSaleWindow(p) {
    var now = new Date();
    if (p.saleStart && now < new Date(p.saleStart)) return false;
    if (p.saleEnd && now > new Date(p.saleEnd)) return false;
    return true;
  }

  // 收藏 / 最近浏览（localStorage）
  function favList() { try { return JSON.parse(localStorage.getItem('yk_favs') || '[]'); } catch (e) { return []; } }
  function isFav(id) { return favList().indexOf(id) >= 0; }
  function toggleFav(id) {
    var l = favList();
    var i = l.indexOf(id);
    if (i >= 0) l.splice(i, 1); else l.push(id);
    localStorage.setItem('yk_favs', JSON.stringify(l));
    return i < 0;
  }
  function recentList() { try { return JSON.parse(localStorage.getItem('yk_recent') || '[]'); } catch (e) { return []; } }
  function pushRecent(id) {
    var l = recentList().filter(function (x) { return x !== id; });
    l.unshift(id);
    localStorage.setItem('yk_recent', JSON.stringify(l.slice(0, 12)));
  }

  function bindCards(scope) {
    scope.querySelectorAll('.product-card:not(.sold-out)').forEach(function (card) {
      var id = Number(card.getAttribute('data-id'));
      var product = allProducts().filter(function (p) { return p.id === id; })[0];
      card.style.cursor = 'pointer';
      card.addEventListener('click', function (e) {
        if (e.target.closest('.buy-btn') || e.target.closest('.fav-btn')) return;
        pushRecent(id);
        window.location.href = 'product.html?id=' + id;
      });
      var buyBtn = card.querySelector('.buy-btn');
      if (buyBtn && product) {
        buyBtn.addEventListener('click', function (e) {
          e.stopPropagation();
          openModal(product);
        });
      }
    });
    scope.querySelectorAll('.fav-btn').forEach(function (btn) {
      btn.addEventListener('click', function (e) {
        e.stopPropagation();
        var id = Number(btn.getAttribute('data-fav'));
        var on = toggleFav(id);
        btn.classList.toggle('active', on);
        btn.textContent = on ? '♥' : '♡';
      });
    });
  }

  function renderCatalog() {
    els.loading.hidden = true;
    var list, title;
    if (state.view === 'fav') {
      var ids = favList();
      list = allProducts().filter(function (p) { return ids.indexOf(p.id) >= 0; }).filter(matchKeyword);
      title = '我的收藏';
    } else if (state.view === 'recent') {
      var rids = recentList();
      list = rids.map(function (id) { return allProducts().filter(function (p) { return p.id === id; })[0]; })
        .filter(Boolean).filter(matchKeyword);
      title = '最近浏览';
    } else {
      var group = state.groups.filter(function (g) { return String(g.seriesId) === String(state.activeCat); })[0];
      list = (group ? (group.products || []) : []).filter(matchKeyword);
      title = group ? group.seriesName : '';
    }

    if (!list.length) {
      els.catalogBody.innerHTML = '<div class="empty-tip">没有找到匹配的商品</div>';
      return;
    }
    var html = '<section class="series-block">' +
      '<div class="series-head"><h2 class="series-title">' + escapeHtml(title) + '</h2>' +
      '<span class="series-count">' + list.length + ' 款</span></div>' +
      '<div class="product-grid">' + list.map(cardHtml).join('') + '</div></section>';
    els.catalogBody.innerHTML = html;
    bindCards(els.catalogBody);
  }

  els.searchInput.addEventListener('input', function () {
    state.keyword = els.searchInput.value.trim();
    renderCatalog();
  });

  document.querySelectorAll('.view-tab').forEach(function (btn) {
    btn.addEventListener('click', function () {
      var v = btn.getAttribute('data-view');
      state.view = (state.view === v) ? '' : v;
      renderViewTabs(); renderCats(); renderCatalog();
    });
  });

  // ---------- 弹窗 ----------
  function openModal(product) {
    state.selectedProduct = product;
    state.selectedMethod = null;
    els.modalProductName.textContent = product.name + (product.spec ? '  ·  ' + product.spec : '');
    var effPrice = (product.salePrice != null && inSaleWindow(product)) ? product.salePrice : product.price;
    els.modalProductPrice.textContent = '¥' + formatPrice(effPrice);
    if (product.imageUrl) {
      els.modalProductImg.src = product.imageUrl;
      els.modalImgWrap.hidden = false;
    } else {
      els.modalImgWrap.hidden = true;
    }
    els.qtyInput.value = 1;
    els.buyerNameInput.value = '';
    els.buyerPhoneInput.value = '';
    els.buyerAddressInput.value = '';
    els.couponInput.value = new URLSearchParams(window.location.search).get('coupon') || '';
    els.contactInput.value = '';
    document.querySelectorAll('.pay-btn').forEach(function (b) { b.classList.remove('active'); });
    els.stepSelect.hidden = false;
    els.stepPay.hidden = true;
    els.stepWaiting.hidden = true;
    els.stepSuccess.hidden = true;
    els.modal.hidden = false;
    updatePriceDisplay();
  }

  function closeModal() { els.modal.hidden = true; }

  function currentQty() {
    var n = parseInt(els.qtyInput.value, 10);
    if (!n || n < 1) n = 1;
    if (n > 999) n = 999;
    return n;
  }
  function updatePriceDisplay() {
    if (!state.selectedProduct) return;
    var p = state.selectedProduct;
    var unit = (p.salePrice != null && inSaleWindow(p)) ? p.salePrice : p.price;
    var total = Number(unit) * currentQty();
    els.modalProductPrice.textContent = '¥' + formatPrice(total) + (currentQty() > 1 ? ' （' + currentQty() + ' 份）' : '');
  }

  els.qtyMinus.addEventListener('click', function () { els.qtyInput.value = Math.max(1, currentQty() - 1); updatePriceDisplay(); });
  els.qtyPlus.addEventListener('click', function () { els.qtyInput.value = Math.min(999, currentQty() + 1); updatePriceDisplay(); });
  els.qtyInput.addEventListener('input', updatePriceDisplay);
  els.modal.addEventListener('click', function (e) { if (e.target === els.modal) closeModal(); });

  document.querySelectorAll('.pay-btn').forEach(function (btn) {
    btn.addEventListener('click', function () {
      document.querySelectorAll('.pay-btn').forEach(function (b) { b.classList.remove('active'); });
      btn.classList.add('active');
      state.selectedMethod = btn.getAttribute('data-method');
    });
  });

  els.confirmOrderBtn.addEventListener('click', function () {
    if (!state.selectedProduct) return;
    if (!state.selectedMethod) { alert('请选择支付方式'); return; }
    var name = els.buyerNameInput.value.trim();
    var phone = els.buyerPhoneInput.value.trim();
    var address = els.buyerAddressInput.value.trim();
    if (!name) { alert('请填写收货人姓名'); return; }
    if (!phone) { alert('请填写手机号'); return; }
    if (!address) { alert('请填写详细收货地址'); return; }
    els.confirmOrderBtn.disabled = true;
    els.confirmOrderBtn.textContent = '生成中…';
    fetch('/api/orders', {
      method: 'POST',
      headers: { 'Content-Type': 'application/json' },
      body: JSON.stringify({
        productId: state.selectedProduct.id,
        payMethod: state.selectedMethod,
        quantity: currentQty(),
        couponCode: els.couponInput.value,
        buyerName: name, buyerPhone: phone, buyerAddress: address,
        contact: els.contactInput.value
      })
    }).then(function (r) { return r.json(); }).then(function (res) {
      els.confirmOrderBtn.disabled = false;
      els.confirmOrderBtn.textContent = '生成订单';
      if (res.code !== 200) { alert(res.message || '下单失败'); return; }
      showPayStep(res.data);
    }).catch(function () {
      els.confirmOrderBtn.disabled = false;
      els.confirmOrderBtn.textContent = '生成订单';
      alert('网络异常，请稍后重试');
    });
  });

  function showPayStep(order) {
    els.stepSelect.hidden = true;
    els.stepPay.hidden = false;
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
    els.payWhatsappBtn.href = whatsappUrl(order.whatsapp || state.whatsapp, msg);
  }

  els.paidBtn.addEventListener('click', function () {
    els.stepPay.hidden = true;
    els.stepWaiting.hidden = false;
    var orderNo = els.payOrderNo.textContent;
    els.waitingOrderNo.textContent = orderNo;
    startPolling(orderNo);
  });

  els.waitingOrderNo.addEventListener('click', function () {
    copyToClipboard(els.waitingOrderNo.textContent);
    els.waitingCopyToast.hidden = false;
    setTimeout(function () { els.waitingCopyToast.hidden = true; }, 2000);
  });
  els.manualCheckBtn.addEventListener('click', function () { checkOrderStatus(els.payOrderNo.textContent); });

  function startPolling(orderNo) {
    if (pollingTimer) clearInterval(pollingTimer);
    els.waitingStatus.textContent = '🔄 自动检测中，请稍候…';
    els.waitingStatus.style.color = 'var(--accent)';
    pollingTimer = setInterval(function () { checkOrderStatus(orderNo); }, 3000);
  }
  function stopPolling() { if (pollingTimer) { clearInterval(pollingTimer); pollingTimer = null; } }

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
      }).catch(function () {});
  }

  function copyToClipboard(text) {
    if (!text) return;
    if (navigator.clipboard) { navigator.clipboard.writeText(text); }
    else {
      var ta = document.createElement('textarea');
      ta.value = text; document.body.appendChild(ta); ta.select();
      document.execCommand('copy'); document.body.removeChild(ta);
    }
  }

  els.closeModalBtn.addEventListener('click', function () { stopPolling(); closeModal(); });
  els.successOrderNo.addEventListener('click', function () {
    copyToClipboard(els.successOrderNo.textContent);
    els.copyToast.hidden = false;
    setTimeout(function () { els.copyToast.hidden = true; }, 2000);
  });

  // 首页轮播图
  var bannerState = { list: [], idx: 0, timer: null };
  function fetchBanners() {
    fetch('/api/banners').then(function (r) { return r.json(); }).then(function (res) {
      if (res.code !== 200) return;
      bannerState.list = res.data || [];
      var wrap = el('bannerCarousel');
      if (!bannerState.list.length || !wrap) return;
      wrap.hidden = false;
      renderBannerDots();
      showBanner(0);
      if (bannerState.list.length > 1) {
        bannerState.timer = setInterval(function () {
          showBanner((bannerState.idx + 1) % bannerState.list.length);
        }, 5000);
      }
    }).catch(function () {});
  }
  function renderBannerDots() {
    el('bannerDots').innerHTML = bannerState.list.map(function (_, i) {
      return '<span class="banner-dot' + (i === bannerState.idx ? ' active' : '') + '" data-i="' + i + '"></span>';
    }).join('');
    el('bannerDots').querySelectorAll('.banner-dot').forEach(function (d) {
      d.addEventListener('click', function () { showBanner(Number(d.getAttribute('data-i'))); });
    });
  }
  function showBanner(i) {
    bannerState.idx = i;
    var b = bannerState.list[i];
    el('bannerImg').src = b.imageUrl;
    var slide = el('bannerSlide');
    if (b.linkUrl) { slide.href = b.linkUrl; slide.style.pointerEvents = 'auto'; }
    else { slide.href = 'javascript:void(0)'; slide.style.pointerEvents = 'none'; }
    renderBannerDots();
  }

  // ---------- 深色模式 / 返回顶部 / 移动底部导航 ----------
  function initExtras() {
    // 深色模式
    var dark = localStorage.getItem('yk_dark') === '1';
    if (dark) document.body.classList.add('dark');
    var right = document.querySelector('.topbar-right');
    if (right) {
      var db = document.createElement('button');
      db.className = 'theme-toggle';
      db.title = '切换深色模式';
      db.textContent = dark ? '☀️' : '🌙';
      db.addEventListener('click', function () {
        var on = document.body.classList.toggle('dark');
        localStorage.setItem('yk_dark', on ? '1' : '0');
        db.textContent = on ? '☀️' : '🌙';
      });
      right.insertBefore(db, right.firstChild);
    }
    // 返回顶部
    var bt = document.createElement('button');
    bt.className = 'back-top';
    bt.textContent = '↑';
    bt.title = '返回顶部';
    bt.addEventListener('click', function () { window.scrollTo({ top: 0, behavior: 'smooth' }); });
    document.body.appendChild(bt);
    window.addEventListener('scroll', function () {
      bt.classList.toggle('show', window.scrollY > 400);
    });
    // 移动底部导航
    var nav = document.createElement('nav');
    nav.className = 'mobile-nav';
    nav.innerHTML =
      '<a href="/">🏠<span>首页</span></a>' +
      '<a href="#" data-act="cats">🗂<span>分类</span></a>' +
      '<a href="#" data-act="fav">♥<span>收藏</span></a>' +
      '<a href="simple/order-search.html">📦<span>查单</span></a>';
    document.body.appendChild(nav);
    nav.querySelectorAll('a[data-act]').forEach(function (a) {
      a.addEventListener('click', function (e) {
        e.preventDefault();
        var act = a.getAttribute('data-act');
        if (act === 'cats') { document.querySelector('.shop-side').scrollIntoView({ behavior: 'smooth' }); }
        if (act === 'fav') { state.view = 'fav'; renderViewTabs(); renderCats(); renderCatalog(); window.scrollTo({ top: 0, behavior: 'smooth' }); }
      });
    });
  }

  initExtras();
  fetchContact();
  fetchNotices();
  fetchBanners();
  fetchProducts();
})();
