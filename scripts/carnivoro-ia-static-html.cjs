#!/usr/bin/env node
/**
 * Gera HTML estático (preto/branco) das políticas do Scanner de Rótulo Carnívoro IA.
 * Somente PT-BR. Modelo Barber / NEXUS — independente da vitrine Flutter.
 */
const fs = require('node:fs');
const path = require('node:path');

const DATA = require('./carnivoro-ia-legal-data.cjs');
const { LEGAL_HEAD_ICONS } = require('./legal-static-head-icons.cjs');

const ORIGIN = 'https://perfectgestdev.com';

function esc(s) {
  return String(s)
    .replace(/&/g, '&amp;')
    .replace(/</g, '&lt;')
    .replace(/>/g, '&gt;')
    .replace(/"/g, '&quot;');
}

function bodyHtml(text) {
  const parts = String(text).split(/(<table[\s\S]*?<\/table>|<a href="[^"]*">[^<]*<\/a>)/g);
  return parts
    .map((part) => {
      if (part.startsWith('<table')) return `<div class="table-scroll">${part}</div>`;
      if (part.startsWith('<a ')) return part;
      return esc(part).replace(/\n/g, '<br>\n');
    })
    .join('');
}

function sectionsHtml(sections) {
  return sections
    .map(
      (s) =>
        `<section class="block"><h2>${esc(s.heading)}</h2><div class="body">${bodyHtml(s.body)}</div></section>`,
    )
    .join('\n');
}

function footerLinks(pageId) {
  const L = DATA.labels.pt;
  const S = DATA.pageSlugs;
  const items = [
    { id: 'privacy', label: L.privacy, href: `/${S.privacy}` },
    { id: 'terms', label: L.terms, href: `/${S.terms}` },
    { id: 'deletion', label: L.deletion, href: `/${S.deletion}` },
    { id: 'faq', label: L.faq, href: `/${S.faq}` },
  ];
  return items
    .map((item) => {
      if (item.id === pageId) {
        return `<span class="footer-current">${esc(item.label)}</span>`;
      }
      return `<a href="${item.href}">${esc(item.label)}</a>`;
    })
    .join('<span class="sep"> · </span>');
}

function buildPage(pageId) {
  const page = DATA.pages[pageId];
  const canonical = `${ORIGIN}/${page.slug}`;
  const title = page.titles.pt;

  return `<!DOCTYPE html>
<html lang="pt-BR">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <meta name="color-scheme" content="light only">
  <meta name="robots" content="index, follow">
  <title>${esc(title)}</title>
  <meta name="description" content="${esc(title)}">
  <link rel="canonical" href="${canonical}">${LEGAL_HEAD_ICONS}
  <style>
    :root { color-scheme: light only; }
    * { box-sizing: border-box; }
    html, body {
      margin: 0; padding: 0;
      background: #fff; color: #000;
      font-family: "Segoe UI", "Segoe UI Web", "Helvetica Neue", Arial, sans-serif;
      font-size: 14px; line-height: 1.6;
      overflow-x: hidden;
    }
    .top {
      display: flex; align-items: center; justify-content: space-between;
      padding: 12px 24px; border-bottom: 1px solid #e1e1e1;
      background: #fff;
    }
    .top-title { font-size: 15px; font-weight: 600; color: #000; max-width: 100%; }
    main { max-width: 800px; width: 100%; margin: 0 auto; padding: 24px 16px 40px; overflow-x: hidden; }
    .page-title { font-size: 26px; font-weight: 600; margin: 0 0 8px; color: #000; }
    .legal-header {
      background: #f3f3f3; border: 1px solid #e1e1e1;
      padding: 16px; margin-bottom: 28px; color: #000;
    }
    .block { margin-bottom: 24px; }
    .block h2 { font-size: 16px; font-weight: 600; margin: 0 0 8px; color: #000; }
    .block .body { color: #000; max-width: 100%; overflow-wrap: anywhere; }
    .block .body a { color: #0067b8; }
    .table-scroll {
      max-width: 100%;
      overflow-x: auto;
      -webkit-overflow-scrolling: touch;
      margin: 12px 0 16px;
    }
    table.compare-table {
      width: 100%;
      min-width: 0;
      border-collapse: collapse;
      font-size: 13px;
      line-height: 1.55;
      table-layout: auto;
      height: auto;
    }
    table.compare-table th,
    table.compare-table td {
      border: 1px solid #ccc;
      padding: 10px 12px;
      text-align: left;
      vertical-align: top;
      height: auto;
      min-height: 2.5em;
      white-space: normal;
      word-break: break-word;
      overflow-wrap: anywhere;
      line-height: 1.55;
      hyphens: auto;
    }
    table.compare-table thead th {
      background: #f3f3f3;
      font-weight: 600;
    }
    table.compare-table tbody tr:nth-child(even) td { background: #fafafa; }
    table.compare-table td:first-child,
    table.compare-table th:first-child { max-width: 38%; }
    @media (max-width: 560px) {
      table.compare-table { font-size: 12px; }
      table.compare-table th,
      table.compare-table td { padding: 10px 8px; line-height: 1.6; }
      table.compare-table td:first-child,
      table.compare-table th:first-child { max-width: none; width: auto; }
    }
    footer {
      border-top: 1px solid #e1e1e1; padding-top: 16px; margin-top: 32px;
      text-align: center; font-size: 13px; line-height: 1.8;
    }
    footer a { color: #0067b8; text-decoration: underline; }
    footer .footer-current { color: #000; font-weight: 600; }
    footer .sep { color: #666; }
  </style>
</head>
<body>
  <header class="top">
    <div class="top-title">${esc(title)}</div>
  </header>
  <main>
    <h1 class="page-title">${esc(title)}</h1>
    <div class="legal-header">${bodyHtml(page.header.pt)}</div>
    ${sectionsHtml(page.sections.pt)}
    <footer>
      <div>${footerLinks(pageId)}</div>
    </footer>
  </main>
</body>
</html>`;
}

function writeAll(buildWeb) {
  fs.mkdirSync(buildWeb, { recursive: true });
  const slugs = [];
  for (const pageId of Object.keys(DATA.pages)) {
    const slug = DATA.pages[pageId].slug;
    slugs.push(slug);
    fs.writeFileSync(path.join(buildWeb, `${slug}.html`), buildPage(pageId), 'utf8');
  }
  return slugs;
}

module.exports = { writeAll, buildPage };

if (require.main === module) {
  const out = process.argv[2] || path.join(__dirname, '..', 'build', 'web');
  const slugs = writeAll(out);
  console.log(`carnivoro-ia-static-html: ${slugs.length} paginas -> ${out}`);
}
