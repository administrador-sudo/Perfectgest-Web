#!/usr/bin/env node
/**
 * Sincroniza scripts/carnivoro-ia-legal-data.cjs a partir dos markdowns
 * do app Scanner de Rótulo Carnívoro IA (somente PT-BR).
 * Fonte: Projetos/CARNIVORO-IA-APP/docs
 */
'use strict';

const fs = require('node:fs');
const path = require('node:path');

const ROOT = path.join(__dirname, '..');
const MD_DIR = path.join(ROOT, '..', '..', 'CARNIVORO-IA-APP', 'docs');
const OUT_CJS = path.join(__dirname, 'carnivoro-ia-legal-data.cjs');

const FILES = {
  privacy: 'politica-privacidade.md',
  terms: 'termos-de-uso.md',
  deletion: 'politica-exclusao-dados.md',
  faq: 'faq.md',
};

const PAGE_SLUGS = {
  privacy: 'carnivoro-ia-politica-privacidade',
  terms: 'carnivoro-ia-termos',
  deletion: 'carnivoro-ia-exclusao-dados',
  faq: 'carnivoro-ia-faq',
};

const LINK_MAP = {
  'politica-privacidade.md': `/${PAGE_SLUGS.privacy}`,
  'termos-de-uso.md': `/${PAGE_SLUGS.terms}`,
  'politica-exclusao-dados.md': `/${PAGE_SLUGS.deletion}`,
  'faq.md': `/${PAGE_SLUGS.faq}`,
};

function readMd(name) {
  const p = path.join(MD_DIR, name);
  if (!fs.existsSync(p)) throw new Error(`Ficheiro em falta: ${p}`);
  return fs.readFileSync(p, 'utf8').replace(/\r\n/g, '\n');
}

function escHtml(s) {
  return String(s)
    .replace(/&/g, '&amp;')
    .replace(/</g, '&lt;')
    .replace(/>/g, '&gt;')
    .replace(/"/g, '&quot;');
}

function resolveHref(href) {
  const clean = String(href).trim().split('#')[0];
  if (LINK_MAP[clean]) return LINK_MAP[clean];
  if (/^https?:\/\//i.test(href)) return href;
  return href;
}

function stripInline(text) {
  return String(text)
    .replace(/`([^`]+)`/g, '$1')
    .replace(/\*\*([^*]+)\*\*/g, '$1')
    .replace(/(^|[^*])\*([^*\n]+)\*(?!\*)/g, '$1$2');
}

function applyLinks(text) {
  return stripInline(text).replace(/\[([^\]]+)\]\(([^)]+)\)/g, (_, label, href) => {
    const url = resolveHref(href);
    return `<a href="${escHtml(url)}">${escHtml(stripInline(label))}</a>`;
  });
}

function isRule(line) {
  return line.trim() === '---';
}

function isTableLine(line) {
  const t = line.trim();
  return t.startsWith('|') && t.includes('|', 1);
}

function isTableSep(line) {
  return /^\s*\|?\s*:?-{3,}:?\s*(\|\s*:?-{3,}:?\s*)+\|?\s*$/.test(line);
}

function tableToHtml(lines) {
  const rows = lines.filter((line) => !isTableSep(line)).map((line) => {
    const raw = line.trim().replace(/^\|/, '').replace(/\|$/, '');
    return raw.split('|').map((cell) => applyLinks(cell.trim()));
  });
  if (!rows.length) return '';
  const head = rows[0];
  const body = rows.slice(1);
  const th = head.map((c) => `<th>${c}</th>`).join('');
  const trs = body
    .map((row) => `<tr>${row.map((c) => `<td>${c}</td>`).join('')}</tr>`)
    .join('');
  return `<table class="compare-table"><thead><tr>${th}</tr></thead><tbody>${trs}</tbody></table>`;
}

function linesToBody(lines) {
  const out = [];
  for (let i = 0; i < lines.length; i += 1) {
    const line = lines[i];
    if (isRule(line)) continue;
    if (isTableLine(line)) {
      const block = [];
      while (i < lines.length && (isTableLine(lines[i]) || isTableSep(lines[i]))) {
        block.push(lines[i]);
        i += 1;
      }
      i -= 1;
      out.push(tableToHtml(block));
      continue;
    }
    const sub = line.match(/^###\s+(.+)$/);
    if (sub) {
      out.push('');
      out.push(applyLinks(sub[1].trim()));
      continue;
    }
    out.push(applyLinks(line));
  }
  return out.join('\n').replace(/\n{3,}/g, '\n\n').trim();
}

function parseDoc(content, mode) {
  const lines = content.split('\n');
  let title = '';
  const intro = [];
  const sections = [];
  let category = '';
  let current = null;
  let seenSection = false;

  function flush() {
    if (!current) return;
    const body = linesToBody(current.body);
    if (current.heading && body) sections.push({ heading: current.heading, body });
    current = null;
  }

  for (const line of lines) {
    const h1 = line.match(/^#\s+(.+)$/);
    if (h1 && !title) {
      title = stripInline(h1[1].trim());
      continue;
    }
    const h2 = line.match(/^##\s+(.+)$/);
    if (h2) {
      seenSection = true;
      if (mode === 'faq') {
        flush();
        category = stripInline(h2[1].trim());
        continue;
      }
      flush();
      current = { heading: stripInline(h2[1].trim()), body: [] };
      continue;
    }
    const h3 = line.match(/^###\s+(.+)$/);
    if (mode === 'faq' && h3) {
      flush();
      const question = stripInline(h3[1].trim());
      current = {
        heading: category ? `${category} — ${question}` : question,
        body: [],
      };
      continue;
    }
    if (!seenSection) {
      if (!isRule(line)) intro.push(line.replace(/[ \t]+$/g, ''));
      continue;
    }
    if (current) current.body.push(line.replace(/[ \t]+$/g, ''));
  }
  flush();

  return {
    title,
    header: linesToBody(intro),
    sections: sections.filter((s) => s.heading && s.body),
  };
}

function buildData() {
  const parsed = {};
  for (const [id, file] of Object.entries(FILES)) {
    parsed[id] = parseDoc(readMd(file), id === 'faq' ? 'faq' : 'doc');
  }

  const pages = {};
  for (const id of Object.keys(FILES)) {
    pages[id] = {
      slug: PAGE_SLUGS[id],
      titles: { pt: parsed[id].title },
      header: { pt: parsed[id].header },
      sections: { pt: parsed[id].sections },
    };
  }

  return {
    product: 'Scanner de Rótulo Carnívoro IA',
    package: 'com.perfectgest_carnivoro',
    origin: 'https://perfectgestdev.com',
    pageSlugs: PAGE_SLUGS,
    header: { pt: parsed.privacy.header },
    labels: {
      pt: {
        privacy: 'Privacidade',
        terms: 'Termos',
        deletion: 'Exclusão de dados',
        faq: 'FAQ',
      },
    },
    pages,
  };
}

function sync() {
  const missing = Object.values(FILES).filter((name) => !fs.existsSync(path.join(MD_DIR, name)));
  if (missing.length) {
    if (!fs.existsSync(OUT_CJS)) {
      throw new Error(`Ficheiro em falta: ${path.join(MD_DIR, missing[0])}`);
    }
    console.log(
      `carnivoro-ia-sync-legal-from-md: fonte ausente (${missing.join(', ')}). Mantida a copia ja gerada.`,
    );
    return require(OUT_CJS);
  }
  const data = buildData();
  const banner =
    '/**\n' +
    ' * Gerado por scripts/carnivoro-ia-sync-legal-from-md.cjs — não editar manualmente.\n' +
    ' * Fonte: CARNIVORO-IA-APP/docs (PT-BR).\n' +
    ' */\n';
  fs.writeFileSync(
    OUT_CJS,
    `'use strict';\n${banner}module.exports = ${JSON.stringify(data, null, 2)};\n`,
    'utf8',
  );
  const counts = Object.entries(data.pages)
    .map(([id, page]) => `${id}=${page.sections.pt.length}`)
    .join('; ');
  console.log(`carnivoro-ia-sync-legal-from-md: ${counts}`);
  return data;
}

module.exports = { sync, buildData };

if (require.main === module) {
  sync();
}
