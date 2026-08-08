/* 站内全文搜索（基于 Fuse.js + /index.json） */
(function () {
  const input = document.getElementById('searchInput');
  const results = document.getElementById('searchResults');
  const status = document.getElementById('searchStatus');
  if (!input || !results) return;

  let fuse = null;

  fetch('/index.json')
    .then(function (r) {
      if (!r.ok) throw new Error('HTTP ' + r.status);
      return r.json();
    })
    .then(function (data) {
      fuse = new Fuse(data, {
        keys: ['title', 'content', 'tags', 'summary'],
        threshold: 0.35,
        ignoreLocation: true,
        includeScore: true
      });
      input.disabled = false;
      input.placeholder = '输入关键词搜索文章…';
      if (status) status.textContent = '共索引 ' + data.length + ' 篇文章，输入关键词开始搜索';
    })
    .catch(function () {
      if (status) status.textContent = '搜索索引加载失败，请稍后重试';
      input.disabled = false;
      input.placeholder = '搜索暂不可用';
    });

  function render(items) {
    results.innerHTML = items
      .map(function (h) {
        const p = h.item;
        const tags = (p.tags || [])
          .map(function (t) {
            return '<a class="tag" href="/tags/' + encodeURIComponent(t) + '/">' + t + '</a>';
          })
          .join('');
        return (
          '<article class="post-card">' +
          '<h3 class="post-title"><a href="' + p.url + '">' + escapeHtml(p.title) + '</a></h3>' +
          '<div class="post-meta"><time>' + p.date + '</time><span class="dot">·</span><span class="post-tags">' + tags + '</span></div>' +
          (p.summary ? '<p class="post-excerpt">' + escapeHtml(p.summary) + '</p>' : '') +
          '</article>'
        );
      })
      .join('');

    if (!items.length) {
      results.innerHTML = '<p class="muted">没有找到相关文章，换个关键词试试。</p>';
    }
  }

  input.addEventListener('input', function () {
    const q = input.value.trim();
    if (!q) {
      results.innerHTML = '';
      if (status) status.textContent = fuse ? '共索引 ' + fuse.getIndex().docs.length + ' 篇文章，输入关键词开始搜索' : '正在加载搜索索引…';
      return;
    }
    if (!fuse) {
      if (status) status.textContent = '搜索索引仍在加载，请稍候…';
      return;
    }
    const hits = fuse.search(q).slice(0, 20);
    render(hits);
    if (status) status.textContent = '找到 ' + hits.length + ' 条结果';
  });

  function escapeHtml(s) {
    const div = document.createElement('div');
    div.textContent = s == null ? '' : String(s);
    return div.innerHTML;
  }
})();
