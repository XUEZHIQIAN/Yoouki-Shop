(function () {
  var TOKEN_KEY = 'yoouki_admin_token';
  var USER_KEY = 'yoouki_admin_user';

  var state = { series: [], products: [], editingId: null };
  var loadedTabs = {};

  var el = function (id) { return document.getElementById(id); };

  // ---------- 鉴权请求封装 ----------
  function authFetch(url, options) {
    options = options || {};
    options.headers = Object.assign({}, options.headers, {
      'Authorization': 'Bearer ' + sessionStorage.getItem(TOKEN_KEY)
    });
    return fetch(url, options).then(function (res) {
      if (res.status === 401) {
        logout();
        throw new Error('登录已过期');
      }
      // 任何写操作成功后，使其它页签缓存失效，下次打开重新拉取
      if (options.method && options.method !== 'GET' && res.ok) loadedTabs = {};
      return res;
    });
  }

  function getJson(url) {
    return authFetch(url).then(function (r) { return r.json(); });
  }

  function postJson(url, body) {
    return authFetch(url, {
      method: 'POST',
      headers: { 'Content-Type': 'application/json' },
      body: JSON.stringify(body)
    }).then(function (r) { return r.json(); });
  }

  function putJson(url, body) {
    return authFetch(url, {
      method: 'PUT',
      headers: { 'Content-Type': 'application/json' },
      body: JSON.stringify(body || {})
    }).then(function (r) { return r.json(); });
  }

  function del(url) {
    return authFetch(url, { method: 'DELETE' }).then(function (r) { return r.json(); });
  }

  function uploadFile(file) {
    var form = new FormData();
    form.append('file', file);
    return authFetch('/api/admin/upload', { method: 'POST', body: form }).then(function (r) { return r.json(); });
  }

  // ---------- 登录 ----------
  function isLoggedIn() { return !!sessionStorage.getItem(TOKEN_KEY); }

  function showApp() {
    el('loginScreen').hidden = true;
    el('adminShell').hidden = false;
    loadAll();
  }

  function showLogin() {
    el('loginScreen').hidden = false;
    el('adminShell').hidden = true;
  }

  function logout() {
    sessionStorage.removeItem(TOKEN_KEY);
    sessionStorage.removeItem(USER_KEY);
    showLogin();
  }

  el('loginForm').addEventListener('submit', function (e) {
    e.preventDefault();
    var username = el('loginUsername').value.trim();
    var password = el('loginPassword').value;
    el('loginError').hidden = true;
    fetch('/api/admin/login', {
      method: 'POST',
      headers: { 'Content-Type': 'application/json' },
      body: JSON.stringify({ username: username, password: password })
    }).then(function (r) { return r.json(); }).then(function (res) {
      if (res.code !== 200) {
        el('loginError').textContent = res.message || '登录失败';
        el('loginError').hidden = false;
        return;
      }
      sessionStorage.setItem(TOKEN_KEY, res.data.token);
      sessionStorage.setItem(USER_KEY, username);
      showApp();
    }).catch(function () {
      el('loginError').textContent = '网络异常，请稍后重试';
      el('loginError').hidden = false;
    });
  });

  el('logoutBtn').addEventListener('click', logout);

  // ---------- 页签切换 ----------
  document.querySelectorAll('.admin-nav-item').forEach(function (btn) {
    btn.addEventListener('click', function () {
      document.querySelectorAll('.admin-nav-item').forEach(function (b) { b.classList.remove('active'); });
      btn.classList.add('active');
      document.querySelectorAll('.admin-panel').forEach(function (p) { p.hidden = true; });
      var tab = btn.getAttribute('data-tab');
      el('panel-' + tab).hidden = false;
      ensureTab(tab);
    });
  });

  function loadAll() {
    loadedTabs = { statistics: true };
    loadStatistics();
    loadTrend(7);
    loadOrderBadge();
  }

  // 页签懒加载：打开时才拉取该页签数据，减少首屏并发请求
  function ensureTab(tab) {
    if (loadedTabs[tab]) return;
    loadedTabs[tab] = true;
    if (tab === 'statistics') { loadStatistics(); loadTrend(7); }
    else if (tab === 'products') { loadSeries(); loadProducts(); loadSettings(); }
    else if (tab === 'series') { loadSeries(); }
    else if (tab === 'orders') { loadOrders(); }
    else if (tab === 'notices') { loadNotices(); }
    else if (tab === 'articles') { loadArticles(); }
    else if (tab === 'coupons') { loadCoupons(); }
    else if (tab === 'logs') { loadLogs(); }
    else if (tab === 'customers') { loadCustomers(); }
    else if (tab === 'banners') { loadBanners(); }
    else if (tab === 'backups') { loadBackups(); }
    else if (tab === 'payment') { loadPaymentConfig(); }
  }

  // ---------- 数据统计 ----------
  function loadStatistics(startDate, endDate) {
    var url = '/api/admin/orders/statistics';
    if (startDate && endDate) {
      url += '?startDate=' + encodeURIComponent(startDate) + '&endDate=' + encodeURIComponent(endDate);
    }
    getJson(url).then(function (res) {
      if (res.code !== 200) return;
      var s = res.data || {};
      document.getElementById('statTotalOrders').textContent = formatNumber(s.totalCount);
      document.getElementById('statPaidOrders').textContent = formatNumber(s.paidCount);
      document.getElementById('statPendingOrders').textContent = formatNumber(s.pendingCount);
      document.getElementById('statCancelledOrders').textContent = formatNumber(s.cancelledCount);
      document.getElementById('statPaidAmount').textContent = '¥' + formatAmount(s.paidAmount);
      document.getElementById('statPendingAmount').textContent = '¥' + formatAmount(s.pendingAmount);
      document.getElementById('statTotalAmount').textContent = '¥' + formatAmount(s.totalAmount);
      document.getElementById('statTodayPaidAmount').textContent = '¥' + formatAmount(s.todayPaidAmount);
      document.getElementById('statRefundedAmount').textContent = '¥' + formatAmount(s.refundedAmount);
    });
  }

  function formatDate(date) {
    var y = date.getFullYear();
    var m = String(date.getMonth() + 1).padStart(2, '0');
    var d = String(date.getDate()).padStart(2, '0');
    return y + '-' + m + '-' + d;
  }

  function setStatRange(range) {
    var start, end;
    var today = new Date();
    switch (range) {
      case 'today':
        start = formatDate(today);
        end = start;
        break;
      case 'week':
        var weekAgo = new Date(today);
        weekAgo.setDate(today.getDate() - 6);
        start = formatDate(weekAgo);
        end = formatDate(today);
        break;
      case 'month':
        start = formatDate(new Date(today.getFullYear(), today.getMonth(), 1));
        end = formatDate(today);
        break;
      case 'all':
      default:
        start = '';
        end = '';
    }
    document.getElementById('statStartDate').value = start;
    document.getElementById('statEndDate').value = end;
    loadStatistics(start, end);
  }

  document.getElementById('statStartDate').addEventListener('change', function () {
    var start = document.getElementById('statStartDate').value;
    var end = document.getElementById('statEndDate').value;
    if (start && end) loadStatistics(start, end);
  });

  document.getElementById('statEndDate').addEventListener('change', function () {
    var start = document.getElementById('statStartDate').value;
    var end = document.getElementById('statEndDate').value;
    if (start && end) loadStatistics(start, end);
  });

  document.querySelectorAll('.stat-quick-btns .table-btn').forEach(function (btn) {
    btn.addEventListener('click', function () {
      document.querySelectorAll('.stat-quick-btns .table-btn').forEach(function (b) { b.classList.remove('active'); });
      btn.classList.add('active');
      setStatRange(btn.getAttribute('data-range'));
    });
  });

  function formatNumber(n) {
    return (n == null ? 0 : n).toLocaleString();
  }

  function formatAmount(n) {
    if (n == null) return '0.00';
    var num = Number(n);
    return num % 1 === 0 ? num.toFixed(0) : num.toFixed(2);
  }

  // ---------- 分类管理 ----------
  function loadSeries() {
    getJson('/api/admin/series').then(function (res) {
      if (res.code !== 200) return;
      state.series = res.data || [];
      renderSeriesTable();
      renderSeriesSelect();
    });
  }

  function renderSeriesTable() {
    el('seriesTableBody').innerHTML = state.series.map(function (s) {
      return '<tr draggable="true" data-id="' + s.id + '" class="series-row">' +
        '<td class="drag-handle" title="拖动排序">⠿</td>' +
        '<td>' + s.id + '</td>' +
        '<td>' + escapeHtml(s.name) + '</td>' +
        '<td>' +
          '<button class="table-btn" data-action="edit-series" data-id="' + s.id + '">编辑</button>' +
          '<button class="table-btn danger" data-action="delete-series" data-id="' + s.id + '">删除</button>' +
        '</td>' +
      '</tr>';
    }).join('');

    el('seriesTableBody').querySelectorAll('button').forEach(function (btn) {
      btn.addEventListener('click', function () {
        var id = Number(btn.getAttribute('data-id'));
        var action = btn.getAttribute('data-action');
        if (action === 'edit-series') editSeries(id);
        else if (action === 'delete-series') deleteSeries(id);
      });
    });

    bindSeriesDrag();
  }

  // 拖拽排序
  var dragRow = null;
  function bindSeriesDrag() {
    var tbody = el('seriesTableBody');
    tbody.querySelectorAll('.series-row').forEach(function (row) {
      row.addEventListener('dragstart', function (e) {
        dragRow = row;
        row.classList.add('dragging');
        e.dataTransfer.effectAllowed = 'move';
        try { e.dataTransfer.setData('text/plain', row.getAttribute('data-id')); } catch (err) {}
      });
      row.addEventListener('dragend', function () {
        row.classList.remove('dragging');
        dragRow = null;
        // 依据 DOM 顺序重排 state.series
        var order = [];
        tbody.querySelectorAll('.series-row').forEach(function (r) {
          order.push(Number(r.getAttribute('data-id')));
        });
        state.series.sort(function (a, b) { return order.indexOf(a.id) - order.indexOf(b.id); });
      });
      row.addEventListener('dragover', function (e) {
        e.preventDefault();
        if (!dragRow || dragRow === row) return;
        var rect = row.getBoundingClientRect();
        var after = (e.clientY - rect.top) > rect.height / 2;
        if (after) row.parentNode.insertBefore(dragRow, row.nextSibling);
        else row.parentNode.insertBefore(dragRow, row);
      });
    });
    tbody.addEventListener('dragover', function (e) { e.preventDefault(); });
  }

  el('saveSeriesOrderBtn').addEventListener('click', function () {
    var ids = state.series.map(function (s) { return s.id; });
    postJson('/api/admin/series/reorder', { ids: ids }).then(function (res) {
      if (res.code !== 200) { alert(res.message); return; }
      showToast('顺序已保存');
      loadSeries();
      loadProducts();
    });
  });

  function editSeries(id) {
    var series = state.series.find(function (s) { return s.id === id; });
    if (!series) return;
    var newName = prompt('修改分类名称：', series.name);
    if (newName === null) return; // 用户取消
    newName = newName.trim();
    if (!newName) { alert('名称不能为空'); return; }
    if (newName === series.name) return; // 没有修改

    putJson('/api/admin/series/' + id, { name: newName }).then(function (res) {
      if (res.code !== 200) { alert(res.message); return; }
      loadSeries();
    });
  }

  function deleteSeries(id) {
    if (!confirm('确定要删除此分类吗？如果该分类下有商品，将无法删除。')) return;
    del('/api/admin/series/' + id).then(function (res) {
      if (res.code !== 200) { alert(res.message); return; }
      loadSeries();
    });
  }

  function renderSeriesSelect() {
    el('pSeriesId').innerHTML = state.series.map(function (s) {
      return '<option value="' + s.id + '">' + escapeHtml(s.name) + '</option>';
    }).join('');
  }

  el('addSeriesBtn').addEventListener('click', function () {
    var name = el('newSeriesName').value.trim();
    if (!name) { alert('请输入系列名称'); return; }
    var sort = state.series.length;
    postJson('/api/admin/series', { name: name, sortOrder: sort }).then(function (res) {
      if (res.code !== 200) { alert(res.message); return; }
      el('newSeriesName').value = '';
      loadSeries();
    });
  });

  // ---------- 商品管理 ----------
  function loadProducts() {
    getJson('/api/admin/products').then(function (res) {
      if (res.code !== 200) return;
      state.products = res.data || [];
      renderProductTable();
    });
  }

  function renderProductTable() {
    el('productTableBody').innerHTML = state.products.map(function (p) {
      var on = p.status === 1;
      var stock = (p.stock == null || p.stock < 0) ? '不限' : p.stock;
      var lowStock = (p.stock != null && p.stock >= 0 && p.stock <= 5);
      return (
        '<tr draggable="true" data-id="' + p.id + '" class="product-row">' +
          '<td class="drag-handle" title="拖动排序">⠿</td>' +
          '<td><input type="checkbox" class="p-check" data-id="' + p.id + '"></td>' +
          '<td>' + escapeHtml(p.seriesName || '-') + '</td>' +
          '<td>' + escapeHtml(p.name) + '</td>' +
          '<td>' + escapeHtml(p.spec || '') + '</td>' +
          '<td>¥' + p.price + (p.salePrice != null ? ' <small style="color:var(--warn)">折' + p.salePrice + '</small>' : '') + '</td>' +
          '<td' + (lowStock ? ' style="color:var(--warn);font-weight:600;"' : '') + '>' + stock + '</td>' +
          '<td>' + (p.salesCount || 0) + '</td>' +
          '<td>' + (p.isHot ? '<span class="status-tag status-off">热卖</span> ' : '') + (p.isRecommend ? '<span class="status-tag status-on">推荐</span>' : '') + '</td>' +
          '<td><span class="status-tag ' + (on ? 'status-on' : 'status-off') + '">' + (on ? '上架中' : '已下架') + '</span></td>' +
          '<td>' +
            '<button class="table-btn" data-action="edit" data-id="' + p.id + '">编辑</button>' +
            '<button class="table-btn" data-action="clone" data-id="' + p.id + '">克隆</button>' +
            '<button class="table-btn" data-action="qr" data-id="' + p.id + '">二维码</button>' +
            '<button class="table-btn" data-action="toggle" data-id="' + p.id + '" data-status="' + (on ? 0 : 1) + '">' + (on ? '下架' : '上架') + '</button>' +
            '<button class="table-btn danger" data-action="delete" data-id="' + p.id + '">删除</button>' +
          '</td>' +
        '</tr>'
      );
    }).join('');

    el('productTableBody').querySelectorAll('button').forEach(function (btn) {
      btn.addEventListener('click', function () {
        var id = Number(btn.getAttribute('data-id'));
        var action = btn.getAttribute('data-action');
        if (action === 'edit') {
          getJson('/api/admin/products/' + id).then(function (r) {
            if (r.code === 200) openProductModal(r.data);
          });
        }
        if (action === 'clone') {
          postJson('/api/admin/products/' + id + '/clone', {}).then(function (res) {
            if (res.code !== 200) { alert(res.message); return; }
            showToast('已克隆，副本默认下架');
            loadProducts();
          });
        }
        if (action === 'qr') window.open('/api/products/' + id + '/qr', '_blank');
        if (action === 'toggle') toggleStatus(id, Number(btn.getAttribute('data-status')));
        if (action === 'delete') deleteProduct(id);
      });
    });
    bindProductDrag();
  }

  var dragProductRow = null;
  function bindProductDrag() {
    var tbody = el('productTableBody');
    tbody.querySelectorAll('.product-row').forEach(function (row) {
      row.addEventListener('dragstart', function (e) {
        dragProductRow = row; row.classList.add('dragging');
        e.dataTransfer.effectAllowed = 'move';
        try { e.dataTransfer.setData('text/plain', row.getAttribute('data-id')); } catch (err) {}
      });
      row.addEventListener('dragend', function () {
        row.classList.remove('dragging'); dragProductRow = null;
        var order = [];
        tbody.querySelectorAll('.product-row').forEach(function (r) { order.push(Number(r.getAttribute('data-id'))); });
        state.products.sort(function (a, b) { return order.indexOf(a.id) - order.indexOf(b.id); });
      });
      row.addEventListener('dragover', function (e) {
        e.preventDefault();
        if (!dragProductRow || dragProductRow === row) return;
        var rect = row.getBoundingClientRect();
        var after = (e.clientY - rect.top) > rect.height / 2;
        if (after) row.parentNode.insertBefore(dragProductRow, row.nextSibling);
        else row.parentNode.insertBefore(dragProductRow, row);
      });
    });
    tbody.addEventListener('dragover', function (e) { e.preventDefault(); });
  }

  el('saveProductOrderBtn').addEventListener('click', function () {
    var ids = state.products.map(function (p) { return p.id; });
    postJson('/api/admin/products/reorder', { ids: ids }).then(function (res) {
      if (res.code !== 200) { alert(res.message); return; }
      showToast('商品顺序已保存'); loadProducts();
    });
  });

  el('batchPriceBtn').addEventListener('click', function () {
    var ids = selectedProductIds();
    if (!ids.length) { alert('请先勾选商品'); return; }
    var mode = el('priceMode').value;
    var value = Number(el('priceValue').value);
    if (!value && value !== 0) { alert('请输入数值'); return; }
    if (!confirm('确认对 ' + ids.length + ' 个商品批量改价？')) return;
    postJson('/api/admin/products/batch-price', { ids: ids, mode: mode, value: value }).then(function (res) {
      if (res.code !== 200) { alert(res.message); return; }
      showToast('批量改价完成'); loadProducts();
    });
  });

  el('exportProductsBtn').addEventListener('click', function () {
    authFetch('/api/admin/products/export').then(function (r) { return r.blob(); }).then(function (blob) {
      var url = URL.createObjectURL(blob);
      var a = document.createElement('a'); a.href = url; a.download = 'products.csv';
      document.body.appendChild(a); a.click(); a.remove(); URL.revokeObjectURL(url);
    });
  });
  el('importProductsBtn').addEventListener('click', function () { el('importProductsFile').click(); });
  el('importProductsFile').addEventListener('change', function (e) {
    var f = e.target.files[0];
    if (!f) return;
    var reader = new FileReader();
    reader.onload = function () {
      postJson('/api/admin/products/import', { content: reader.result }).then(function (res) {
        if (res.code !== 200) { alert(res.message); return; }
        showToast('导入 ' + res.data + ' 条'); loadProducts();
      });
    };
    reader.readAsText(f, 'UTF-8');
    e.target.value = '';
  });

  function loadSettings() {
    getJson('/api/admin/settings').then(function (res) {
      if (res.code !== 200) return;
      el('autoOffToggle').checked = res.data.autoOff === '1';
    });
  }
  el('autoOffToggle').addEventListener('change', function () {
    putJson('/api/admin/settings', { autoOff: el('autoOffToggle').checked ? '1' : '0' }).then(function (res) {
      if (res.code === 200) showToast('设置已保存');
    });
  });

  function selectedProductIds() {
    var ids = [];
    el('productTableBody').querySelectorAll('.p-check:checked').forEach(function (c) {
      ids.push(Number(c.getAttribute('data-id')));
    });
    return ids;
  }

  el('selectAllProducts').addEventListener('change', function () {
    var checked = el('selectAllProducts').checked;
    el('productTableBody').querySelectorAll('.p-check').forEach(function (c) { c.checked = checked; });
  });

  function batchAction(url, extra) {
    var ids = selectedProductIds();
    if (!ids.length) { alert('请先勾选商品'); return; }
    var body = Object.assign({ ids: ids }, extra || {});
    postJson(url, body).then(function (res) {
      if (res.code !== 200) { alert(res.message); return; }
      el('selectAllProducts').checked = false;
      loadProducts();
    });
  }
  el('batchOnBtn').addEventListener('click', function () { batchAction('/api/admin/products/batch-status', { status: 1 }); });
  el('batchOffBtn').addEventListener('click', function () { batchAction('/api/admin/products/batch-status', { status: 0 }); });
  el('batchDelBtn').addEventListener('click', function () {
    if (!confirm('确定删除勾选的商品？不可恢复')) return;
    batchAction('/api/admin/products/batch-delete');
  });

  function findProduct(id) {
    for (var i = 0; i < state.products.length; i++) if (state.products[i].id === id) return state.products[i];
    return null;
  }

  function toggleStatus(id, status) {
    putJson('/api/admin/products/' + id + '/status', { status: status }).then(function (res) {
      if (res.code !== 200) { alert(res.message); return; }
      loadProducts();
    });
  }

  function deleteProduct(id) {
    if (!confirm('确定删除该商品吗？此操作不可恢复')) return;
    del('/api/admin/products/' + id).then(function (res) {
      if (res.code !== 200) { alert(res.message); return; }
      loadProducts();
    });
  }

  el('addProductBtn').addEventListener('click', function () { openProductModal(null); });
  el('productModal').addEventListener('click', function (e) { if (e.target === el('productModal')) closeProductModal(); });

  function openProductModal(product) {
    state.editingId = product ? product.id : null;
    state.editingImageUrl = product ? (product.imageUrl || '') : '';
    state.editingImages = product && product.images ? JSON.parse(product.images) : [];
    el('productModalTitle').textContent = product ? '编辑商品' : '新增商品';
    el('pSeriesId').value = product ? product.seriesId : (state.series[0] ? state.series[0].id : '');
    el('pName').value = product ? product.name : '';
    el('pSpec').value = product ? (product.spec || '') : '';
    el('pPrice').value = product ? product.price : '';
    el('pStock').value = product ? (product.stock == null ? -1 : product.stock) : -1;
    el('pSalePrice').value = product && product.salePrice != null ? product.salePrice : '';
    el('pSaleStart').value = product && product.saleStart ? String(product.saleStart).substring(0, 16) : '';
    el('pSaleEnd').value = product && product.saleEnd ? String(product.saleEnd).substring(0, 16) : '';
    el('pRemark').value = product ? (product.remark || '') : '';
    el('pDetail').value = product ? (product.detail || '') : '';
    el('pSort').value = product ? (product.sortOrder || 0) : 0;
    el('pHot').checked = product ? product.isHot === 1 : false;
    el('pRecommend').checked = product ? product.isRecommend === 1 : false;
    el('pStatus').checked = product ? product.status === 1 : true;
    el('pImageFile').value = '';
    el('pImagesFile').value = '';
    renderImagesList();
    if (state.editingImageUrl) {
      el('pImagePreview').src = state.editingImageUrl;
      el('pImagePreview').hidden = false;
    } else {
      el('pImagePreview').hidden = true;
    }
    el('productModal').hidden = false;
  }

  function renderImagesList() {
    el('pImagesList').innerHTML = (state.editingImages || []).map(function (u, i) {
      return '<span style="position:relative;"><img src="' + escapeHtml(u) + '" style="width:60px;height:40px;object-fit:cover;border-radius:6px;">' +
        '<button class="table-btn danger" data-img-i="' + i + '" style="position:absolute;top:-6px;right:-6px;padding:0 5px;">×</button></span>';
    }).join('');
    el('pImagesList').querySelectorAll('button').forEach(function (b) {
      b.addEventListener('click', function () {
        state.editingImages.splice(Number(b.getAttribute('data-img-i')), 1);
        renderImagesList();
      });
    });
  }

  el('pImagesFile').addEventListener('change', function (e) {
    var files = Array.prototype.slice.call(e.target.files || []);
    if (!files.length) return;
    Promise.all(files.map(function (f) { return uploadFile(f); })).then(function (results) {
      results.forEach(function (res) {
        if (res.code === 200) state.editingImages.push(res.data.url);
      });
      renderImagesList();
    });
    e.target.value = '';
  });

  function closeProductModal() { el('productModal').hidden = true; }

  el('pImageFile').addEventListener('change', function (e) {
    if (!e.target.files[0]) return;
    uploadFile(e.target.files[0]).then(function (res) {
      if (res.code !== 200) { alert(res.message); return; }
      state.editingImageUrl = res.data.url;
      el('pImagePreview').src = res.data.url;
      el('pImagePreview').hidden = false;
    });
  });

  el('saveProductBtn').addEventListener('click', function () {
    var body = {
      seriesId: Number(el('pSeriesId').value),
      name: el('pName').value.trim(),
      spec: el('pSpec').value.trim(),
      price: Number(el('pPrice').value || 0),
      stock: Number(el('pStock').value === '' ? -1 : el('pStock').value),
      salePrice: el('pSalePrice').value === '' ? null : Number(el('pSalePrice').value),
      saleStart: el('pSaleStart').value ? el('pSaleStart').value + ':00' : null,
      saleEnd: el('pSaleEnd').value ? el('pSaleEnd').value + ':00' : null,
      imageUrl: state.editingImageUrl || '',
      images: JSON.stringify(state.editingImages || []),
      isHot: el('pHot').checked ? 1 : 0,
      isRecommend: el('pRecommend').checked ? 1 : 0,
      remark: el('pRemark').value.trim(),
      detail: el('pDetail').value.trim(),
      sortOrder: Number(el('pSort').value || 0),
      status: el('pStatus').checked ? 1 : 0
    };
    if (!body.name) { alert('请输入商品名称'); return; }

    var req = state.editingId
      ? putJson('/api/admin/products/' + state.editingId, body)
      : postJson('/api/admin/products', body);

    req.then(function (res) {
      if (res.code !== 200) { alert(res.message); return; }
      closeProductModal();
      loadProducts();
    });
  });

  // ---------- 订单管理 ----------
  function orderFilterQuery() {
    var params = [];
    var k = el('orderKeyword').value.trim();
    var s = el('orderStatus').value;
    var sd = el('orderStart').value;
    var ed = el('orderEnd').value;
    if (k) params.push('keyword=' + encodeURIComponent(k));
    if (s) params.push('status=' + encodeURIComponent(s));
    if (sd) params.push('startDate=' + encodeURIComponent(sd));
    if (ed) params.push('endDate=' + encodeURIComponent(ed));
    return params.length ? '?' + params.join('&') : '';
  }

  var orderPage = 1, orderTotal = 0;
  var ORDER_SIZE = 10;

  function loadOrders() {
    var q = orderFilterQuery();
    getJson('/api/admin/orders' + q + (q ? '&' : '?') + 'page=' + orderPage + '&size=' + ORDER_SIZE).then(function (res) {
      if (res.code !== 200) return;
      var d = res.data || {};
      orderTotal = d.total || 0;
      renderOrderTable(d.records || []);
      renderOrderPager();
    });
  }

  function renderOrderPager() {
    var pages = Math.max(1, Math.ceil(orderTotal / ORDER_SIZE));
    if (orderPage > pages) orderPage = pages;
    el('orderPager').innerHTML =
      '<button class="table-btn" id="orderPrev" ' + (orderPage <= 1 ? 'disabled' : '') + '>上一页</button>' +
      '<span class="pager-info">第 ' + orderPage + ' / ' + pages + ' 页 · 共 ' + orderTotal + ' 条</span>' +
      '<button class="table-btn" id="orderNext" ' + (orderPage >= pages ? 'disabled' : '') + '>下一页</button>';
    el('orderPrev').addEventListener('click', function () { if (orderPage > 1) { orderPage--; loadOrders(); } });
    el('orderNext').addEventListener('click', function () { if (orderPage < pages) { orderPage++; loadOrders(); } });
  }

  el('orderFilterBtn').addEventListener('click', function () { orderPage = 1; loadOrders(); });
  el('orderKeyword').addEventListener('keydown', function (e) { if (e.key === 'Enter') { orderPage = 1; loadOrders(); } });
  el('exportOrdersBtn').addEventListener('click', function () {
    // 带 token 下载：用 fetch 拿 blob 再触发下载
    authFetch('/api/admin/orders/export' + orderFilterQuery()).then(function (r) { return r.blob(); }).then(function (blob) {
      var url = URL.createObjectURL(blob);
      var a = document.createElement('a');
      a.href = url; a.download = 'orders.csv';
      document.body.appendChild(a); a.click(); a.remove();
      URL.revokeObjectURL(url);
    });
  });

  var statusLabel = { PENDING: '待付款', PAID: '已付款', CANCELLED: '已取消', REFUNDED: '已退款' };
  var statusClass = { PENDING: 'status-off', PAID: 'status-on', CANCELLED: 'status-off', REFUNDED: 'status-off' };
  var lastOrders = [];

  function renderOrderTable(orders) {
    lastOrders = orders;
    el('orderTableBody').innerHTML = orders.map(function (o) {
      var buyerInfo = '姓名：' + (o.buyerName || '-') + '\n手机号：' + (o.buyerPhone || '-') + '\n详细地址：' + (o.buyerAddress || '-');
      var buyerBrief = (o.buyerName || '-') + ' / ' + (o.buyerPhone || '-');
      var method = o.payMethod === 'ALIPAY' ? '支付宝' : '微信';
      return (
        '<tr>' +
          '<td><input type="checkbox" class="o-check" data-id="' + o.id + '"></td>' +
          '<td><span class="copy-cell" title="点击复制">' + o.orderNo + '</span></td>' +
          '<td class="o-product">' + escapeHtml(o.productName) + ' <small>x' + (o.quantity || 1) + '</small></td>' +
          '<td class="o-amount">¥' + o.price +
            (o.discountAmount > 0 ? '<br><small>省¥' + o.discountAmount + (o.couponCode ? '·' + escapeHtml(o.couponCode) : '') + '</small>' : '') +
            '<br><small>' + method + '</small></td>' +
          '<td><span class="info-cell">' + escapeHtml(buyerBrief) +
            '<span class="info-tooltip">' + escapeHtml(buyerInfo).replace(/\n/g, '<br>') + '<br><small>点击复制</small></span>' +
          '</span></td>' +
          '<td><div class="track-cell">' +
            '<input class="tracking-input" id="tracking_' + o.id + '" value="' + escapeHtml(o.trackingNo || '') + '" placeholder="快递单号" title="点击复制单号">' +
            '<button class="track-query" data-action="queryTracking" data-id="' + o.id + '" title="查询快递">🔍</button>' +
          '</div></td>' +
          '<td><input class="tracking-input" id="note_' + o.id + '" value="' + escapeHtml(o.adminNote || '') + '" placeholder="备注" style="width:100px;"></td>' +
          '<td><span class="status-tag ' + statusClass[o.payStatus] + '">' + statusLabel[o.payStatus] + '</span></td>' +
          '<td class="o-time">' + (o.createTime || '').replace('T', ' ') + '</td>' +
          '<td class="o-actions">' +
            (o.payStatus === 'PENDING'
              ? '<button class="table-btn btn-paid" data-action="paid" data-id="' + o.id + '">已付款</button>' +
                '<button class="table-btn btn-cancel" data-action="cancel" data-id="' + o.id + '">取消</button>'
              : '') +
            (o.payStatus === 'PAID' ? '<button class="table-btn btn-cancel" data-action="refund" data-id="' + o.id + '">退款</button>' : '') +
            '<button class="table-btn btn-tracking" data-action="saveTracking" data-id="' + o.id + '">保存单号</button>' +
            '<button class="table-btn btn-note" data-action="saveNote" data-id="' + o.id + '">保存备注</button>' +
            '<button class="table-btn" data-action="timeline" data-id="' + o.id + '">时间线</button>' +
            '<button class="table-btn" data-action="print" data-id="' + o.id + '">打印</button>' +
            '<button class="table-btn danger" data-action="deleteOrder" data-id="' + o.id + '">删除</button>' +
          '</td>' +
        '</tr>'
      );
    }).join('');

    // 订单号点击复制
    el('orderTableBody').querySelectorAll('.copy-cell').forEach(function (span) {
      span.addEventListener('click', function () {
        copyToClipboard(span.textContent);
        showToast('订单号已复制');
      });
    });

    // 快递单号输入框：点击即复制单号
    el('orderTableBody').querySelectorAll('.tracking-input').forEach(function (inp) {
      inp.addEventListener('click', function () {
        if (inp.value.trim()) {
          copyToClipboard(inp.value.trim());
          showToast('快递单号已复制');
        }
      });
    });

    // 详细信息 hover 显示完整信息，点击复制
    el('orderTableBody').querySelectorAll('.info-cell').forEach(function (span) {
      span.addEventListener('click', function () {
        var tooltip = span.querySelector('.info-tooltip');
        copyToClipboard(tooltip.textContent.replace('点击复制', '').trim());
        showToast('信息已复制');
      });
    });

    el('orderTableBody').querySelectorAll('button').forEach(function (btn) {
      btn.addEventListener('click', function () {
        var id = btn.getAttribute('data-id');
        var action = btn.getAttribute('data-action');
        if (action === 'paid') {
          putJson('/api/admin/orders/' + id + '/paid').then(function (res) {
            if (res.code !== 200) { alert(res.message); return; }
            loadOrders();
          });
        }
        if (action === 'cancel') {
          putJson('/api/admin/orders/' + id + '/cancel').then(function (res) {
            if (res.code !== 200) { alert(res.message); return; }
            loadOrders();
          });
        }
        if (action === 'saveTracking') {
          var trackingInput = el('tracking_' + id);
          var trackingNo = trackingInput ? trackingInput.value.trim() : '';
          putJson('/api/admin/orders/' + id + '/tracking', { trackingNo: trackingNo }).then(function (res) {
            if (res.code !== 200) { alert(res.message); return; }
            alert('快递单号保存成功');
          });
        }
        if (action === 'saveNote') {
          var noteInput = el('note_' + id);
          var note = noteInput ? noteInput.value.trim() : '';
          putJson('/api/admin/orders/' + id + '/note', { note: note }).then(function (res) {
            if (res.code !== 200) { alert(res.message); return; }
            showToast('备注已保存');
          });
        }
        if (action === 'refund') {
          if (!confirm('确认将该订单标记为已退款？')) return;
          putJson('/api/admin/orders/' + id + '/refund').then(function (res) {
            if (res.code !== 200) { alert(res.message); return; }
            loadOrders(); loadStatistics();
          });
        }
        if (action === 'copyTracking') {
          var ti = el('tracking_' + id);
          if (ti && ti.value.trim()) { copyToClipboard(ti.value.trim()); showToast('单号已复制'); }
          else alert('暂无快递单号');
        }
        if (action === 'queryTracking') {
          var ti2 = el('tracking_' + id);
          var tn = ti2 ? ti2.value.trim() : '';
          if (!tn) { alert('暂无快递单号'); return; }
          window.open('https://www.kuaidi100.com/chaxun?nu=' + encodeURIComponent(tn), '_blank');
        }
        if (action === 'timeline') {
          var o = lastOrders.filter(function (x) { return String(x.id) === String(id); })[0];
          if (o) showTimeline(o);
        }
        if (action === 'print') {
          var op = lastOrders.filter(function (x) { return String(x.id) === String(id); })[0];
          if (op) printOrder(op);
        }
        if (action === 'deleteOrder') {
          if (!confirm('确定删除该订单？删除后不可恢复。')) return;
          del('/api/admin/orders/' + id).then(function (res) {
            if (res.code !== 200) { alert(res.message); return; }
            showToast('订单已删除');
            loadOrders(); loadOrderBadge(); loadStatistics();
          });
        }
      });
    });
  }

  function showTimeline(o) {
    var rows = [
      ['下单', o.createTime],
      ['付款', o.paidTime],
      ['发货', o.shippedTime],
      ['取消', o.cancelledTime],
      ['退款', o.refundedTime]
    ];
    el('timelineBody').innerHTML = '<div class="tl-order">' + escapeHtml(o.orderNo) + '</div>' +
      rows.filter(function (r) { return r[1]; }).map(function (r) {
        return '<div class="tl-item"><span class="tl-dot"></span><span class="tl-label">' + r[0] + '</span><span class="tl-time">' + String(r[1]).replace('T', ' ') + '</span></div>';
      }).join('') || '<div class="tl-item">暂无时间记录</div>';
    el('timelineModal').hidden = false;
  }
  el('timelineModal').addEventListener('click', function (e) { if (e.target === el('timelineModal')) el('timelineModal').hidden = true; });

  function printOrder(o) {
    var w = window.open('', '_blank');
    w.document.write('<html><head><title>发货单 ' + o.orderNo + '</title><style>body{font-family:sans-serif;padding:24px;font-size:13px;}table{border-collapse:collapse;width:100%;}td,th{border:1px solid #999;padding:6px 8px;text-align:left;}h1{font-size:18px;}</style></head><body>' +
      '<h1>Yoouki 发货单</h1>' +
      '<table>' +
      '<tr><th>订单号</th><td>' + o.orderNo + '</td></tr>' +
      '<tr><th>商品</th><td>' + escapeHtml(o.productName) + ' x' + (o.quantity || 1) + '</td></tr>' +
      '<tr><th>金额</th><td>¥' + o.price + '</td></tr>' +
      '<tr><th>收货人</th><td>' + escapeHtml(o.buyerName || '') + '</td></tr>' +
      '<tr><th>手机号</th><td>' + escapeHtml(o.buyerPhone || '') + '</td></tr>' +
      '<tr><th>地址</th><td>' + escapeHtml(o.buyerAddress || '') + '</td></tr>' +
      '<tr><th>快递单号</th><td>' + escapeHtml(o.trackingNo || '') + '</td></tr>' +
      '<tr><th>备注</th><td>' + escapeHtml(o.adminNote || '') + '</td></tr>' +
      '<tr><th>下单时间</th><td>' + String(o.createTime || '').replace('T', ' ') + '</td></tr>' +
      '</table></body></html>');
    w.document.close();
    w.focus();
    w.print();
  }

  // 订单批量操作 + 待付款角标
  function selectedOrderIds() {
    var ids = [];
    el('orderTableBody').querySelectorAll('.o-check:checked').forEach(function (c) { ids.push(Number(c.getAttribute('data-id'))); });
    return ids;
  }
  el('selectAllOrders').addEventListener('change', function () {
    var ck = el('selectAllOrders').checked;
    el('orderTableBody').querySelectorAll('.o-check').forEach(function (c) { c.checked = ck; });
  });
  el('batchPaidBtn').addEventListener('click', function () {
    var ids = selectedOrderIds();
    if (!ids.length) { alert('请先勾选订单'); return; }
    postJson('/api/admin/orders/batch-paid', { ids: ids }).then(function (res) {
      if (res.code !== 200) { alert(res.message); return; }
      showToast('批量已付款完成'); loadOrders(); loadStatistics(); loadProducts();
    });
  });
  el('batchCancelBtn').addEventListener('click', function () {
    var ids = selectedOrderIds();
    if (!ids.length) { alert('请先勾选订单'); return; }
    if (!confirm('确认批量取消勾选订单？')) return;
    postJson('/api/admin/orders/batch-cancel', { ids: ids }).then(function (res) {
      if (res.code !== 200) { alert(res.message); return; }
      showToast('批量取消完成'); loadOrders(); loadStatistics();
    });
  });
  function loadOrderBadge() {
    getJson('/api/admin/orders/pending-count').then(function (res) {
      if (res.code !== 200) return;
      var n = res.data || 0;
      var b = el('orderBadge');
      b.textContent = n;
      b.hidden = n <= 0;
    });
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
    toast.style.cssText = 'position:fixed;top:20px;left:50%;transform:translateX(-50%);background:var(--accent);color:var(--accent-ink);padding:10px 24px;border-radius:10px;font-size:14px;font-weight:600;z-index:9999;pointer-events:none;';
    document.body.appendChild(toast);
    setTimeout(function () { toast.remove(); }, 1500);
  }

  // ---------- 收款设置 ----------
  function loadPaymentConfig() {
    getJson('/api/admin/payment-config').then(function (res) {
      if (res.code !== 200) return;
      var c = res.data;
      el('whatsappInput').value = c.whatsapp || '';
      el('telegramInput').value = c.telegram || '';
      if (c.alipayQrUrl) { el('alipayPreview').src = c.alipayQrUrl; el('alipayPreview').hidden = false; }
      if (c.wechatQrUrl) { el('wechatPreview').src = c.wechatQrUrl; el('wechatPreview').hidden = false; }
      state.paymentConfig = c;
    });
  }

  el('alipayFile').addEventListener('change', function (e) {
    if (!e.target.files[0]) return;
    uploadFile(e.target.files[0]).then(function (res) {
      if (res.code !== 200) { alert(res.message); return; }
      state.paymentConfig = state.paymentConfig || {};
      state.paymentConfig.alipayQrUrl = res.data.url;
      el('alipayPreview').src = res.data.url;
      el('alipayPreview').hidden = false;
    });
  });

  el('wechatFile').addEventListener('change', function (e) {
    if (!e.target.files[0]) return;
    uploadFile(e.target.files[0]).then(function (res) {
      if (res.code !== 200) { alert(res.message); return; }
      state.paymentConfig = state.paymentConfig || {};
      state.paymentConfig.wechatQrUrl = res.data.url;
      el('wechatPreview').src = res.data.url;
      el('wechatPreview').hidden = false;
    });
  });

  el('savePaymentBtn').addEventListener('click', function () {
    var body = {
      alipayQrUrl: (state.paymentConfig && state.paymentConfig.alipayQrUrl) || '',
      wechatQrUrl: (state.paymentConfig && state.paymentConfig.wechatQrUrl) || '',
      whatsapp: el('whatsappInput').value.trim(),
      telegram: el('telegramInput').value.trim()
    };
    putJson('/api/admin/payment-config', body).then(function (res) {
      if (res.code !== 200) { alert(res.message); return; }
      alert('保存成功');
    });
  });

  // ---------- 账号设置 ----------
  el('changePasswordBtn').addEventListener('click', function () {
    var oldPassword = el('oldPasswordInput').value;
    var newPassword = el('newPasswordInput').value;
    if (!oldPassword || !newPassword) { alert('请填写完整'); return; }
    postJson('/api/admin/change-password', {
      username: sessionStorage.getItem(USER_KEY),
      oldPassword: oldPassword,
      newPassword: newPassword
    }).then(function (res) {
      if (res.code !== 200) { alert(res.message); return; }
      alert('密码修改成功，请重新登录');
      logout();
    });
  });

  function escapeHtml(str) {
    return String(str == null ? '' : str).replace(/[&<>"']/g, function (c) {
      return { '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;', "'": '&#39;' }[c];
    });
  }

  // ---------- 公告管理 ----------
  var noticeState = { list: [], editingId: null };
  function loadNotices() {
    getJson('/api/admin/notices').then(function (res) {
      if (res.code !== 200) return;
      noticeState.list = res.data || [];
      renderNoticeTable();
    });
  }
  function renderNoticeTable() {
    el('noticeTableBody').innerHTML = noticeState.list.map(function (n) {
      return '<tr>' +
        '<td>' + escapeHtml(n.title) + '</td>' +
        '<td style="max-width:300px;overflow:hidden;text-overflow:ellipsis;white-space:nowrap;">' + escapeHtml(n.content || '') + '</td>' +
        '<td><span class="status-tag ' + (n.enabled === 1 ? 'status-on' : 'status-off') + '">' + (n.enabled === 1 ? '启用' : '停用') + '</span></td>' +
        '<td>' + (n.sortOrder || 0) + '</td>' +
        '<td><button class="table-btn" data-action="edit-notice" data-id="' + n.id + '">编辑</button>' +
        '<button class="table-btn danger" data-action="del-notice" data-id="' + n.id + '">删除</button></td></tr>';
    }).join('');
    el('noticeTableBody').querySelectorAll('button').forEach(function (btn) {
      btn.addEventListener('click', function () {
        var id = Number(btn.getAttribute('data-id'));
        var action = btn.getAttribute('data-action');
        if (action === 'edit-notice') openNoticeModal(noticeState.list.find(function (x) { return x.id === id; }));
        if (action === 'del-notice') {
          if (!confirm('确定删除该公告？')) return;
          del('/api/admin/notices/' + id).then(function (r) { if (r.code === 200) loadNotices(); else alert(r.message); });
        }
      });
    });
  }
  function openNoticeModal(n) {
    noticeState.editingId = n ? n.id : null;
    el('noticeModalTitle').textContent = n ? '编辑公告' : '新增公告';
    el('nTitle').value = n ? n.title : '';
    el('nContent').value = n ? (n.content || '') : '';
    el('nSort').value = n ? (n.sortOrder || 0) : 0;
    el('nEnabled').checked = n ? n.enabled === 1 : true;
    el('noticeModal').hidden = false;
  }
  el('addNoticeBtn').addEventListener('click', function () { openNoticeModal(null); });
  el('noticeModal').addEventListener('click', function (e) { if (e.target === el('noticeModal')) el('noticeModal').hidden = true; });
  el('saveNoticeBtn').addEventListener('click', function () {
    var body = {
      title: el('nTitle').value.trim(),
      content: el('nContent').value.trim(),
      sortOrder: Number(el('nSort').value || 0),
      enabled: el('nEnabled').checked ? 1 : 0
    };
    if (!body.title) { alert('请输入标题'); return; }
    var req = noticeState.editingId
      ? putJson('/api/admin/notices/' + noticeState.editingId, body)
      : postJson('/api/admin/notices', body);
    req.then(function (r) { if (r.code === 200) { el('noticeModal').hidden = true; loadNotices(); } else alert(r.message); });
  });

  // ---------- 博客管理 ----------
  var articleState = { list: [], editingId: null, coverUrl: '' };
  function loadArticles() {
    getJson('/api/admin/articles').then(function (res) {
      if (res.code !== 200) return;
      articleState.list = res.data || [];
      renderArticleTable();
    });
  }
  function renderArticleTable() {
    el('articleTableBody').innerHTML = articleState.list.map(function (a) {
      return '<tr>' +
        '<td>' + escapeHtml(a.title) + '</td>' +
        '<td style="max-width:260px;overflow:hidden;text-overflow:ellipsis;white-space:nowrap;">' + escapeHtml(a.summary || '') + '</td>' +
        '<td><span class="status-tag ' + (a.enabled === 1 ? 'status-on' : 'status-off') + '">' + (a.enabled === 1 ? '已发布' : '草稿') + '</span></td>' +
        '<td>' + (a.createTime || '').replace('T', ' ') + '</td>' +
        '<td><button class="table-btn" data-action="edit-article" data-id="' + a.id + '">编辑</button>' +
        '<button class="table-btn danger" data-action="del-article" data-id="' + a.id + '">删除</button></td></tr>';
    }).join('');
    el('articleTableBody').querySelectorAll('button').forEach(function (btn) {
      btn.addEventListener('click', function () {
        var id = Number(btn.getAttribute('data-id'));
        var action = btn.getAttribute('data-action');
        if (action === 'edit-article') openArticleModal(articleState.list.find(function (x) { return x.id === id; }));
        if (action === 'del-article') {
          if (!confirm('确定删除该文章？')) return;
          del('/api/admin/articles/' + id).then(function (r) { if (r.code === 200) loadArticles(); else alert(r.message); });
        }
      });
    });
  }
  function openArticleModal(a) {
    articleState.editingId = a ? a.id : null;
    articleState.coverUrl = a ? (a.coverUrl || '') : '';
    el('articleModalTitle').textContent = a ? '编辑文章' : '新增文章';
    el('aTitle').value = a ? a.title : '';
    el('aSummary').value = a ? (a.summary || '') : '';
    el('aContent').value = a ? (a.content || '') : '';
    el('aEnabled').checked = a ? a.enabled === 1 : true;
    el('aCoverFile').value = '';
    if (articleState.coverUrl) { el('aCoverPreview').src = articleState.coverUrl; el('aCoverPreview').hidden = false; }
    else el('aCoverPreview').hidden = true;
    el('articleModal').hidden = false;
  }
  el('addArticleBtn').addEventListener('click', function () { openArticleModal(null); });
  el('articleModal').addEventListener('click', function (e) { if (e.target === el('articleModal')) el('articleModal').hidden = true; });
  el('aCoverFile').addEventListener('change', function (e) {
    if (!e.target.files[0]) return;
    uploadFile(e.target.files[0]).then(function (res) {
      if (res.code !== 200) { alert(res.message); return; }
      articleState.coverUrl = res.data.url;
      el('aCoverPreview').src = res.data.url;
      el('aCoverPreview').hidden = false;
    });
  });
  el('saveArticleBtn').addEventListener('click', function () {
    var body = {
      title: el('aTitle').value.trim(),
      summary: el('aSummary').value.trim(),
      content: el('aContent').value,
      coverUrl: articleState.coverUrl || '',
      enabled: el('aEnabled').checked ? 1 : 0
    };
    if (!body.title) { alert('请输入标题'); return; }
    var req = articleState.editingId
      ? putJson('/api/admin/articles/' + articleState.editingId, body)
      : postJson('/api/admin/articles', body);
    req.then(function (r) { if (r.code === 200) { el('articleModal').hidden = true; loadArticles(); } else alert(r.message); });
  });

  // ---------- 优惠码管理 ----------
  var couponState = { list: [], editingId: null };
  function loadCoupons() {
    getJson('/api/admin/coupons').then(function (res) {
      if (res.code !== 200) return;
      couponState.list = res.data || [];
      el('couponTableBody').innerHTML = couponState.list.map(function (c) {
        return '<tr>' +
          '<td>' + escapeHtml(c.code) + '</td>' +
          '<td>' + c.discountRate + '（' + Math.round(c.discountRate * 10) + '折）</td>' +
          '<td>' + (c.usedCount || 0) + ' / ' + (c.maxUses ? c.maxUses : '不限') + '</td>' +
          '<td>' + (c.minAmount > 0 ? '¥' + c.minAmount : '-') + '</td>' +
          '<td>' + (c.expireTime ? String(c.expireTime).replace('T', ' ').substring(0, 16) : '-') + '</td>' +
          '<td><span class="status-tag ' + (c.enabled === 1 ? 'status-on' : 'status-off') + '">' + (c.enabled === 1 ? '启用' : '停用') + '</span></td>' +
          '<td><button class="table-btn" data-action="edit-coupon" data-id="' + c.id + '">编辑</button>' +
          '<button class="table-btn danger" data-action="del-coupon" data-id="' + c.id + '">删除</button></td></tr>';
      }).join('');
      el('couponTableBody').querySelectorAll('button').forEach(function (btn) {
        btn.addEventListener('click', function () {
          var id = Number(btn.getAttribute('data-id'));
          var action = btn.getAttribute('data-action');
          if (action === 'edit-coupon') openCouponModal(couponState.list.find(function (x) { return x.id === id; }));
          if (action === 'del-coupon') {
            if (!confirm('确定删除该优惠码？')) return;
            del('/api/admin/coupons/' + id).then(function (r) { if (r.code === 200) loadCoupons(); else alert(r.message); });
          }
        });
      });
    });
  }
  function openCouponModal(c) {
    couponState.editingId = c ? c.id : null;
    el('couponModalTitle').textContent = c ? '编辑优惠码' : '新增优惠码';
    el('cCode').value = c ? c.code : '';
    el('cRate').value = c ? c.discountRate : 0.90;
    el('cMaxUses').value = c ? (c.maxUses || 0) : 0;
    el('cMinAmount').value = c ? (c.minAmount || 0) : 0;
    el('cExpire').value = c && c.expireTime ? String(c.expireTime).substring(0, 16) : '';
    el('cEnabled').checked = c ? c.enabled === 1 : true;
    el('couponModal').hidden = false;
  }
  el('addCouponBtn').addEventListener('click', function () { openCouponModal(null); });
  el('couponModal').addEventListener('click', function (e) { if (e.target === el('couponModal')) el('couponModal').hidden = true; });
  el('saveCouponBtn').addEventListener('click', function () {
    var body = {
      code: el('cCode').value.trim(),
      discountRate: Number(el('cRate').value),
      maxUses: Number(el('cMaxUses').value || 0),
      minAmount: Number(el('cMinAmount').value || 0),
      expireTime: el('cExpire').value ? el('cExpire').value + ':00' : null,
      enabled: el('cEnabled').checked ? 1 : 0
    };
    if (!body.code) { alert('请输入优惠码'); return; }
    var req = couponState.editingId
      ? putJson('/api/admin/coupons/' + couponState.editingId, body)
      : postJson('/api/admin/coupons', body);
    req.then(function (r) { if (r.code === 200) { el('couponModal').hidden = true; loadCoupons(); } else alert(r.message); });
  });

  // ---------- 操作日志 ----------
  function loadLogs() {
    getJson('/api/admin/logs?limit=100').then(function (res) {
      if (res.code !== 200) return;
      el('logTableBody').innerHTML = (res.data || []).map(function (l) {
        return '<tr>' +
          '<td>' + (l.createTime || '').replace('T', ' ') + '</td>' +
          '<td>' + escapeHtml(l.adminUser) + '</td>' +
          '<td>' + escapeHtml(l.action) + '</td>' +
          '<td style="max-width:360px;overflow:hidden;text-overflow:ellipsis;white-space:nowrap;">' + escapeHtml(l.detail) + '</td></tr>';
      }).join('');
    });
  }

  // ---------- 趋势图 ----------
  function loadTrend(days) {
    getJson('/api/admin/orders/trend?days=' + days).then(function (res) {
      if (res.code !== 200) return;
      renderTrend(res.data || [], days);
    });
  }
  function renderTrend(rows, days) {
    // 补全缺失日期
    var map = {};
    rows.forEach(function (r) { map[String(r.d).substring(0, 10)] = r; });
    var points = [];
    var today = new Date();
    for (var i = days - 1; i >= 0; i--) {
      var d = new Date(today); d.setDate(today.getDate() - i);
      var key = d.getFullYear() + '-' + String(d.getMonth() + 1).padStart(2, '0') + '-' + String(d.getDate()).padStart(2, '0');
      var r = map[key] || {};
      points.push({ label: key.substring(5), cnt: Number(r.cnt || 0), amt: Number(r.paidAmount || 0) });
    }
    var W = 640, H = 180, pad = 30;
    var maxCnt = Math.max(1, Math.max.apply(null, points.map(function (p) { return p.cnt; })));
    var maxAmt = Math.max(1, Math.max.apply(null, points.map(function (p) { return p.amt; })));
    var n = points.length;
    function x(i) { return pad + (n === 1 ? 0 : i * (W - pad * 2) / (n - 1)); }
    function yCnt(v) { return H - pad - (v / maxCnt) * (H - pad * 2); }
    function yAmt(v) { return H - pad - (v / maxAmt) * (H - pad * 2); }
    var cntPath = points.map(function (p, i) { return (i ? 'L' : 'M') + x(i).toFixed(1) + ' ' + yCnt(p.cnt).toFixed(1); }).join(' ');
    var amtPath = points.map(function (p, i) { return (i ? 'L' : 'M') + x(i).toFixed(1) + ' ' + yAmt(p.amt).toFixed(1); }).join(' ');
    var labels = points.map(function (p, i) {
      if (n > 10 && i % Math.ceil(n / 8) !== 0 && i !== n - 1) return '';
      return '<text x="' + x(i).toFixed(1) + '" y="' + (H - 8) + '" font-size="10" fill="#6b7280" text-anchor="middle">' + p.label + '</text>';
    }).join('');
    el('trendChart').innerHTML =
      '<svg viewBox="0 0 ' + W + ' ' + H + '" width="100%" height="' + H + '">' +
      '<path d="' + cntPath + '" fill="none" stroke="#0ea472" stroke-width="2"/>' +
      '<path d="' + amtPath + '" fill="none" stroke="#0891b2" stroke-width="2" stroke-dasharray="4 3"/>' +
      labels +
      '</svg>' +
      '<div class="trend-legend"><span><i style="background:#0ea472"></i>订单数（峰值 ' + maxCnt + '）</span>' +
      '<span><i style="background:#0891b2"></i>收款金额（峰值 ¥' + maxAmt + '）</span></div>';
  }
  document.querySelectorAll('[data-trend]').forEach(function (btn) {
    btn.addEventListener('click', function () {
      document.querySelectorAll('[data-trend]').forEach(function (b) { b.classList.remove('active'); });
      btn.classList.add('active');
      loadTrend(Number(btn.getAttribute('data-trend')));
    });
  });

  // ---------- 客户管理 ----------
  function loadCustomers() {
    getJson('/api/admin/customers').then(function (res) {
      if (res.code !== 200) return;
      el('customerTableBody').innerHTML = (res.data || []).map(function (c) {
        return '<tr>' +
          '<td>' + escapeHtml(c.phone) + '</td>' +
          '<td>' + escapeHtml(c.name || '-') + '</td>' +
          '<td>' + c.orderCount + '</td>' +
          '<td>' + c.paidCount + '</td>' +
          '<td>¥' + formatAmount(c.totalPaid) + '</td>' +
          '<td>' + String(c.lastOrder || '').replace('T', ' ') + '</td></tr>';
      }).join('');
    });
  }

  // ---------- 轮播图管理 ----------
  var bannerState = { list: [], editingId: null, imageUrl: '' };
  function loadBanners() {
    getJson('/api/admin/banners').then(function (res) {
      if (res.code !== 200) return;
      bannerState.list = res.data || [];
      el('bannerTableBody').innerHTML = bannerState.list.map(function (b) {
        return '<tr>' +
          '<td><img src="' + escapeHtml(b.imageUrl) + '" style="width:120px;height:34px;object-fit:cover;border-radius:6px;"></td>' +
          '<td>' + escapeHtml(b.linkUrl || '-') + '</td>' +
          '<td>' + (b.sortOrder || 0) + '</td>' +
          '<td><span class="status-tag ' + (b.enabled === 1 ? 'status-on' : 'status-off') + '">' + (b.enabled === 1 ? '启用' : '停用') + '</span></td>' +
          '<td><button class="table-btn" data-action="edit-banner" data-id="' + b.id + '">编辑</button>' +
          '<button class="table-btn danger" data-action="del-banner" data-id="' + b.id + '">删除</button></td></tr>';
      }).join('');
      el('bannerTableBody').querySelectorAll('button').forEach(function (btn) {
        btn.addEventListener('click', function () {
          var id = Number(btn.getAttribute('data-id'));
          var action = btn.getAttribute('data-action');
          if (action === 'edit-banner') openBannerModal(bannerState.list.find(function (x) { return x.id === id; }));
          if (action === 'del-banner') {
            if (!confirm('确定删除该轮播图？')) return;
            del('/api/admin/banners/' + id).then(function (r) { if (r.code === 200) loadBanners(); else alert(r.message); });
          }
        });
      });
    });
  }
  function openBannerModal(b) {
    bannerState.editingId = b ? b.id : null;
    bannerState.imageUrl = b ? (b.imageUrl || '') : '';
    el('bannerModalTitle').textContent = b ? '编辑轮播图' : '新增轮播图';
    el('bLink').value = b ? (b.linkUrl || '') : '';
    el('bSort').value = b ? (b.sortOrder || 0) : 0;
    el('bEnabled').checked = b ? b.enabled === 1 : true;
    el('bImageFile').value = '';
    if (bannerState.imageUrl) { el('bImagePreview').src = bannerState.imageUrl; el('bImagePreview').hidden = false; }
    else el('bImagePreview').hidden = true;
    el('bannerModal').hidden = false;
  }
  el('addBannerBtn').addEventListener('click', function () { openBannerModal(null); });
  el('bannerModal').addEventListener('click', function (e) { if (e.target === el('bannerModal')) el('bannerModal').hidden = true; });
  el('bImageFile').addEventListener('change', function (e) {
    if (!e.target.files[0]) return;
    uploadFile(e.target.files[0]).then(function (res) {
      if (res.code !== 200) { alert(res.message); return; }
      bannerState.imageUrl = res.data.url;
      el('bImagePreview').src = res.data.url;
      el('bImagePreview').hidden = false;
    });
  });
  el('saveBannerBtn').addEventListener('click', function () {
    if (!bannerState.imageUrl) { alert('请上传图片'); return; }
    var body = {
      imageUrl: bannerState.imageUrl,
      linkUrl: el('bLink').value.trim(),
      sortOrder: Number(el('bSort').value || 0),
      enabled: el('bEnabled').checked ? 1 : 0
    };
    var req = bannerState.editingId
      ? putJson('/api/admin/banners/' + bannerState.editingId, body)
      : postJson('/api/admin/banners', body);
    req.then(function (r) { if (r.code === 200) { el('bannerModal').hidden = true; loadBanners(); } else alert(r.message); });
  });

  // ---------- 数据备份 ----------
  function loadBackups() {
    getJson('/api/admin/backups').then(function (res) {
      if (res.code !== 200) return;
      el('backupTableBody').innerHTML = (res.data || []).map(function (b) {
        return '<tr><td>' + escapeHtml(b.name) + '</td><td>' + (b.size / 1024).toFixed(1) + ' KB</td><td>' + escapeHtml(b.time) + '</td></tr>';
      }).join('') || '<tr><td colspan="3">暂无备份</td></tr>';
    });
  }
  el('manualBackupBtn').addEventListener('click', function () {
    el('manualBackupBtn').disabled = true;
    postJson('/api/admin/backups', {}).then(function (res) {
      el('manualBackupBtn').disabled = false;
      if (res.code !== 200) { alert(res.message); return; }
      showToast('备份完成：' + res.data);
      loadBackups();
    });
  });

  // ---------- 初始化 ----------
  if (isLoggedIn()) showApp(); else showLogin();
})();
