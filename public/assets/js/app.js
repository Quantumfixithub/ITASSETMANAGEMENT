/* ITOMS app shell: theme, menu, toasts, confirm prompts, online/offline indicator, backup runner. */
(function () {
  var d = document, root = d.documentElement;
  var themeBtn = d.getElementById('themeBtn');
  if (themeBtn) themeBtn.addEventListener('click', function () {
    var t = root.dataset.theme === 'dark' ? 'light' : 'dark'; root.dataset.theme = t;
    try { localStorage.setItem('itoms-theme', t); } catch (e) {}
    if (window.ITOMSCharts) window.ITOMSCharts.render();
  });
  var menu = d.getElementById('menuBtn'), side = d.getElementById('side');
  if (menu && side) { menu.addEventListener('click', function () { side.classList.toggle('open'); }); d.getElementById('main').addEventListener('click', function () { side.classList.remove('open'); }); }
  setTimeout(function () { d.querySelectorAll('.toasts:not(.static) .toast.t-success').forEach(function (t) { t.style.transition = 'opacity .4s'; t.style.opacity = 0; setTimeout(function () { t.remove(); }, 450); }); }, 5000);
  d.addEventListener('submit', function (e) { var m = e.target.getAttribute('data-confirm'); if (m && !confirm(m)) e.preventDefault(); });
  d.addEventListener('click', function (e) { var b = e.target.closest('[data-print]'); if (b) window.print(); var o = e.target.closest('[data-open]'); if (o) { var dl = d.getElementById(o.dataset.open); dl && dl.showModal(); } var c = e.target.closest('[data-close]'); if (c) c.closest('dialog').close(); });
  function net() {
    var on = navigator.onLine, bar = d.getElementById('offlineBar'), dot = d.getElementById('netDot'), tx = d.getElementById('netText');
    if (bar) bar.hidden = on; if (dot) dot.className = 'dot ' + (on ? 'ok' : 'bad'); if (tx) tx.textContent = on ? 'Online' : 'Offline';
  }
  addEventListener('online', net); addEventListener('offline', net); net();
  // Resumable backup runner (admin/backups?run=ID)
  var run = d.getElementById('backupRun');
  if (run) {
    var id = run.dataset.job, bar = run.querySelector('.bar i'), msg = run.querySelector('.msg');
    (function step() {
      fetch(location.pathname + '?job=' + encodeURIComponent(id), { credentials: 'same-origin' }).then(function (r) { return r.json(); }).then(function (j) {
        if (j.error) { msg.textContent = j.error; return; }
        bar.style.width = (j.pct || 0) + '%';
        if (j.done) { msg.textContent = 'Backup complete (' + j.rows + ' rows). Reloading…'; setTimeout(function () { location.href = location.pathname; }, 800); }
        else { msg.textContent = 'Backing up ' + j.table + '… ' + j.pct + '%'; step(); }
      }).catch(function () { msg.textContent = 'Connection problem. Reload this page to resume — progress is saved.'; });
    
  // Prevent accidental duplicate submissions while preserving server-side idempotency.
  d.addEventListener('submit', function (e) {
    var f = e.target;
    if (f.id === 'ticketForm' && navigator.onLine) {
      var submit = f.querySelector('button[type=submit],button:not([type])');
      if (submit && !f.dataset.submitting) { f.dataset.submitting = '1'; submit.disabled = true; submit.textContent = 'Submitting…'; }
    }
  });
  // Permission-aware site navigator. It indexes links rendered for the signed-in user,
  // so hidden administration pages are never suggested.
  (function () {
    var toggle = d.getElementById('itomsGuideToggle'), panel = d.getElementById('itomsGuidePanel');
    var input = d.getElementById('itomsGuideInput'), results = d.getElementById('itomsGuideResults');
    if (!toggle || !panel || !input || !results) return;
    var links = Array.prototype.slice.call(d.querySelectorAll('.side nav a[href], main a[href]'))
      .filter(function (a) { return a.offsetParent !== null && a.href && a.href.indexOf(location.origin) === 0; })
      .map(function (a) { return { href: a.href, label: (a.textContent || '').replace(/\\s+/g, ' ').trim(), text: (a.textContent + ' ' + a.getAttribute('href')).toLowerCase() }; })
      .filter(function (x, i, all) { return x.label && all.findIndex(function (y) { return y.href === x.href; }) === i; });
    var synonyms = {
      ticket: 'helpdesk support issue request incident', request: 'helpdesk ticket submit track',
      laptop: 'assets equipment inventory', computer: 'assets equipment inventory',
      password: 'profile account settings password reset', profile: 'account settings',
      loan: 'equipment loans borrow return', article: 'knowledge base guide help',
      status: 'service status monitoring uptime', uptime: 'monitoring service status',
      report: 'reports analytics audit', staff: 'users roles departments administration',
      department: 'roles departments users', notification: 'notifications alerts'
    };
    function esc(s) { return String(s).replace(/[&<>"']/g, function (c) { return {'&':'&amp;','<':'&lt;','>':'&gt;','"':'&quot;',"'":'&#39;'}[c]; }); }
    function search(q) {
      q = (q || '').toLowerCase().trim();
      if (!q) { results.innerHTML = '<p class="muted">Start typing a page, service or task.</p>'; return; }
      var terms = q.split(/\\s+/).filter(Boolean);
      var ranked = links.map(function (item) {
        var hay = item.text + ' ' + terms.map(function (t) { return synonyms[t] || ''; }).join(' ');
        var score = terms.reduce(function (n, t) { return n + (hay.indexOf(t) >= 0 ? 3 : 0) + (item.label.toLowerCase().indexOf(t) === 0 ? 2 : 0); }, 0);
        return { item: item, score: score };
      }).filter(function (x) { return x.score > 0; }).sort(function (a,b) { return b.score-a.score; }).slice(0,6);
      results.innerHTML = ranked.length ? ranked.map(function (x) { return '<a href="' + esc(x.item.href) + '">' + esc(x.item.label) + '<small style="display:block;color:var(--muted)">' + esc(new URL(x.item.href).pathname) + '</small></a>'; }).join('') : '<p class="muted">No matching page found. Try a shorter term or use the Helpdesk.</p>';
    }
    toggle.addEventListener('click', function () { panel.hidden = !panel.hidden; toggle.setAttribute('aria-expanded', String(!panel.hidden)); if (!panel.hidden) input.focus(); });
    input.addEventListener('input', function () { search(input.value); });
    input.addEventListener('keydown', function (e) { if (e.key === 'Escape') { panel.hidden = true; toggle.setAttribute('aria-expanded','false'); toggle.focus(); } });
  })();
})();
  }

  // Prevent accidental duplicate submissions while preserving server-side idempotency.
  d.addEventListener('submit', function (e) {
    var f = e.target;
    if (f.id === 'ticketForm' && navigator.onLine) {
      var submit = f.querySelector('button[type=submit],button:not([type])');
      if (submit && !f.dataset.submitting) { f.dataset.submitting = '1'; submit.disabled = true; submit.textContent = 'Submitting…'; }
    }
  });
  // Permission-aware site navigator. It indexes links rendered for the signed-in user,
  // so hidden administration pages are never suggested.
  (function () {
    var toggle = d.getElementById('itomsGuideToggle'), panel = d.getElementById('itomsGuidePanel');
    var input = d.getElementById('itomsGuideInput'), results = d.getElementById('itomsGuideResults');
    if (!toggle || !panel || !input || !results) return;
    var links = Array.prototype.slice.call(d.querySelectorAll('.side nav a[href], main a[href]'))
      .filter(function (a) { return a.offsetParent !== null && a.href && a.href.indexOf(location.origin) === 0; })
      .map(function (a) { return { href: a.href, label: (a.textContent || '').replace(/\\s+/g, ' ').trim(), text: (a.textContent + ' ' + a.getAttribute('href')).toLowerCase() }; })
      .filter(function (x, i, all) { return x.label && all.findIndex(function (y) { return y.href === x.href; }) === i; });
    var synonyms = {
      ticket: 'helpdesk support issue request incident', request: 'helpdesk ticket submit track',
      laptop: 'assets equipment inventory', computer: 'assets equipment inventory',
      password: 'profile account settings password reset', profile: 'account settings',
      loan: 'equipment loans borrow return', article: 'knowledge base guide help',
      status: 'service status monitoring uptime', uptime: 'monitoring service status',
      report: 'reports analytics audit', staff: 'users roles departments administration',
      department: 'roles departments users', notification: 'notifications alerts'
    };
    function esc(s) { return String(s).replace(/[&<>"']/g, function (c) { return {'&':'&amp;','<':'&lt;','>':'&gt;','"':'&quot;',"'":'&#39;'}[c]; }); }
    function search(q) {
      q = (q || '').toLowerCase().trim();
      if (!q) { results.innerHTML = '<p class="muted">Start typing a page, service or task.</p>'; return; }
      var terms = q.split(/\\s+/).filter(Boolean);
      var ranked = links.map(function (item) {
        var hay = item.text + ' ' + terms.map(function (t) { return synonyms[t] || ''; }).join(' ');
        var score = terms.reduce(function (n, t) { return n + (hay.indexOf(t) >= 0 ? 3 : 0) + (item.label.toLowerCase().indexOf(t) === 0 ? 2 : 0); }, 0);
        return { item: item, score: score };
      }).filter(function (x) { return x.score > 0; }).sort(function (a,b) { return b.score-a.score; }).slice(0,6);
      results.innerHTML = ranked.length ? ranked.map(function (x) { return '<a href="' + esc(x.item.href) + '">' + esc(x.item.label) + '<small style="display:block;color:var(--muted)">' + esc(new URL(x.item.href).pathname) + '</small></a>'; }).join('') : '<p class="muted">No matching page found. Try a shorter term or use the Helpdesk.</p>';
    }
    toggle.addEventListener('click', function () { panel.hidden = !panel.hidden; toggle.setAttribute('aria-expanded', String(!panel.hidden)); if (!panel.hidden) input.focus(); });
    input.addEventListener('input', function () { search(input.value); });
    input.addEventListener('keydown', function (e) { if (e.key === 'Escape') { panel.hidden = true; toggle.setAttribute('aria-expanded','false'); toggle.focus(); } });
  })();
})();
