(function () {
  var el = function (id) { return document.getElementById(id); };
  function escapeHtml(s) {
    return String(s == null ? '' : s).replace(/[&<>"']/g, function (c) {
      return { '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;', "'": '&#39;' }[c];
    });
  }
  function fmtDate(s) { return String(s || '').replace('T', ' ').substring(0, 10); }

  fetch('/api/notices').then(function (r) { return r.json(); }).then(function (res) {
    el('noticeLoading').hidden = true;
    if (res.code !== 200) { el('noticeLoading').textContent = '加载失败'; el('noticeLoading').hidden = false; return; }
    var list = res.data || [];
    if (!list.length) { el('noticeList').innerHTML = '<div class="empty-tip">暂无公告</div>'; return; }
    el('noticeList').innerHTML = list.map(function (n) {
      return '<div class="notice-card">' +
        '<div class="notice-card-head">' +
          '<h2 class="notice-card-title">' + escapeHtml(n.title) + '</h2>' +
          '<span class="notice-card-date">' + fmtDate(n.createTime) + '</span>' +
        '</div>' +
        '<p class="notice-card-content">' + escapeHtml(n.content || '') + '</p>' +
      '</div>';
    }).join('');
  }).catch(function () { el('noticeLoading').textContent = '网络异常'; });
})();
