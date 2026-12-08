(function () {
  var state = { articles: [], keyword: '' };
  var el = function (id) { return document.getElementById(id); };

  function escapeHtml(s) {
    return String(s == null ? '' : s).replace(/[&<>"']/g, function (c) {
      return { '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;', "'": '&#39;' }[c];
    });
  }
  function fmtDate(s) {
    if (!s) return '';
    return String(s).replace('T', ' ').substring(0, 10);
  }

  function render() {
    var list = state.articles.filter(function (a) {
      if (!state.keyword) return true;
      return (a.title || '').toLowerCase().indexOf(state.keyword) >= 0 ||
             (a.summary || '').toLowerCase().indexOf(state.keyword) >= 0;
    });
    el('blogLoading').hidden = true;
    if (!list.length) {
      el('blogGrid').innerHTML = '<div class="empty-tip">暂无文章</div>';
      return;
    }
    el('blogGrid').innerHTML = list.map(function (a) {
      var cover = a.coverUrl
        ? '<div class="blog-cover"><img src="' + escapeHtml(a.coverUrl) + '" alt=""></div>'
        : '<div class="blog-cover blog-cover-letter">' + escapeHtml((a.title || '?').charAt(0)) + '</div>';
      return '<a class="blog-card" href="article.html?id=' + a.id + '">' +
        cover +
        '<div class="blog-body">' +
          '<div class="blog-date">' + fmtDate(a.createTime) + '</div>' +
          '<h2 class="blog-title">' + escapeHtml(a.title) + '</h2>' +
          '<p class="blog-summary">' + escapeHtml(a.summary || '') + '</p>' +
          '<span class="blog-more">阅读更多 ›</span>' +
        '</div></a>';
    }).join('');
  }

  el('blogSearch').addEventListener('input', function () {
    state.keyword = el('blogSearch').value.trim().toLowerCase();
    render();
  });

  fetch('/api/articles').then(function (r) { return r.json(); }).then(function (res) {
    if (res.code !== 200) { el('blogLoading').textContent = '加载失败'; return; }
    state.articles = res.data || [];
    render();
  }).catch(function () { el('blogLoading').textContent = '网络异常'; });
})();
