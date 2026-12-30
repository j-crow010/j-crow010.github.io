// Full project descriptions open over the page. A link such as #compass opens one directly.
{
  const sheets = [...document.querySelectorAll('.sheet')];
  const mark = hash => { try { history.replaceState(null, '', hash); } catch { /* preview frames may refuse */ } };
  const open = sheet => {
    sheets.forEach(s => s !== sheet && s.open && s.close());
    if (!sheet.open) sheet.showModal();
    sheet.scrollTop = 0;
    mark('#' + sheet.id);
  };
  sheets.forEach(s => {
    s.querySelector('.close').addEventListener('click', () => s.close());
    s.addEventListener('click', e => { if (e.target === s) s.close(); });
    s.addEventListener('close', () => { if (!sheets.some(o => o.open)) mark('#projects'); });
  });
  document.addEventListener('click', e => {
    const a = e.target.closest('a[href^="#"]');
    const sheet = a && sheets.find(s => '#' + s.id === a.getAttribute('href'));
    if (sheet) { e.preventDefault(); open(sheet); }
  });
  const linked = () => { const s = sheets.find(o => '#' + o.id === location.hash); if (s) open(s); };
  addEventListener('hashchange', linked);
  linked();
}

// Sticky nav: highlight the section on screen.
{
  const links = [...document.querySelectorAll('.site-header nav a[href^="#"]')];
  const spots = links.map(a => document.querySelector(a.getAttribute('href')));
  const update = () => {
    const line = innerHeight * .4;
    let now = -1;
    spots.forEach((s, i) => { if (s.getBoundingClientRect().top <= line) now = i; });
    if (scrollY > 0 && scrollY + innerHeight >= document.documentElement.scrollHeight - 4) now = spots.length - 1;
    links.forEach((a, i) => i === now ? a.setAttribute('aria-current', 'true') : a.removeAttribute('aria-current'));
  };
  addEventListener('scroll', update, { passive: true });
  addEventListener('resize', update);
  update();
}
