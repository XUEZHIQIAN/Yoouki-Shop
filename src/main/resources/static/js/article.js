(function () {
  var el = function (id) { return document.getElementById(id); };
  var id = new URLSearchParams(window.location.search).get('id');
  if (!id) { el('articleLoading').textContent = '文章ID缺失'; return; }

  fetch('/api/articles/' + id).then(function (r) { return r.json(); }).then(function (res) {
    if (res.code !== 200) { el('articleLoading').textContent = res.message || '加载失败'; return; }
    var a = res.data;
    document.title = (a.title || '文章') + ' · Yoouki';
    el('articleDate').textContent = String(a.createTime || '').replace('T', ' ').substring(0, 10);
    el('articleTitle').textContent = a.title || '';
    el('articleContent').innerHTML = a.content || '<p>暂无内容</p>';
    el('articleLoading').hidden = true;
    el('articleWrap').hidden = false;
  }).catch(function () { el('articleLoading').textContent = '网络异常'; });
})();
