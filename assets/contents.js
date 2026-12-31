const outlines = [];

for (const row of document.querySelectorAll('.reading')) {
  const sections = [...row.querySelectorAll('article h2[id]')];
  if (sections.length < 2) continue;

  const nav = document.createElement('nav');
  nav.className = 'outline';
  nav.setAttribute('aria-label', 'Содержание разделов');
  const label = document.createElement('strong');
  label.textContent = 'Содержание';
  nav.append(label);

  const links = sections.map(section => {
    // Одинаковые подзаголовки в разных постах одной ленты.
    if (document.getElementById(section.id) !== section) {
      const base = section.id;
      let number = 2;
      while (document.getElementById(section.id) !== section) {
        section.id = base + '-' + number++;
      }
    }
    const link = document.createElement('a');
    link.href = '#' + section.id;
    link.textContent = section.textContent;
    nav.append(link);
    return link;
  });
  row.append(nav);
  outlines.push({ sections, links });
}

function updateContents() {
  for (const { sections, links } of outlines) {
    const current = sections.findLastIndex(section => section.getBoundingClientRect().top <= 90);
    links.forEach((link, index) => {
      if (index === current) link.setAttribute('aria-current', 'location');
      else link.removeAttribute('aria-current');
    });
  }
}

if (outlines.length) {
  updateContents();
  window.addEventListener('scroll', updateContents, { passive: true });
  window.addEventListener('resize', updateContents);
}
