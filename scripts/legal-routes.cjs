/** Rotas legais — slugs canónicos (URL sem .html). */
const siteSpaPages = [
  'politica-devolucao',
  'politica-privacidade-site',
  'pre-cadastro',
  'faq-contabilgest',
  'contabilidade',
  'contabilidade_Escritorio001',
  'A1_Certificado',
  'orcamento',
  'Barber_Hairdresser',
  'Barber_Admin',
  'Barber_Shops_Admin',
];

const clinicaIiiStaticSlugs = [
  'politica-privacidade-clinica-iii',
  'termos-clinica-iii',
  'dados-saude-lgpd-clinica-iii',
];

const perfectGestIStaticSlugs = [
  'perfectgest-i-politica-privacidade',
  'perfectgest-i-termos',
  'perfectgest-i-exclusao-dados',
  'perfectgest-i-faq',
];

const contabilIStaticSlugs = [
  'contabil-i-politica-privacidade',
  'contabil-i-termos',
  'contabil-i-exclusao-dados',
  'contabil-i-faq',
];

const agendaBarberStaticSlugs = [
  'barber-politica-privacidade',
  'barber-termos',
  'barber-exclusao-dados',
  'barber-faq',
];

const nexusB2bStaticSlugs = [
  'perfectgest-b2b-politica-privacidade',
  'perfectgest-b2b-termos',
  'perfectgest-b2b-exclusao-dados',
  'perfectgest-b2b-faq',
  'nexus-b2b-politica-privacidade',
  'nexus-b2b-termos',
  'nexus-b2b-exclusao-dados',
  'nexus-b2b-faq',
];

const carnivoroIaStaticSlugs = [
  'carnivoro-ia-politica-privacidade',
  'carnivoro-ia-termos',
  'carnivoro-ia-exclusao-dados',
  'carnivoro-ia-faq',
];

const legacyAppRedirects = {
  'politica-privacidade-perfectgest-i':
    'https://sites.google.com/view/perfectgest-i-faq-suporte/politica-em-pt',
  'politica-exclusao-dados-perfectgest-i':
    'https://sites.google.com/view/perfectgest-exclusao-dados/exclus%C3%A3o-de-dados',
};

function allLegalSlugs() {
  return [
    ...siteSpaPages,
    ...clinicaIiiStaticSlugs,
    ...perfectGestIStaticSlugs,
    ...contabilIStaticSlugs,
    ...agendaBarberStaticSlugs,
    ...nexusB2bStaticSlugs,
    ...carnivoroIaStaticSlugs,
    ...Object.keys(legacyAppRedirects),
  ];
}

module.exports = {
  siteSpaPages,
  clinicaIiiStaticSlugs,
  perfectGestIStaticSlugs,
  contabilIStaticSlugs,
  agendaBarberStaticSlugs,
  nexusB2bStaticSlugs,
  carnivoroIaStaticSlugs,
  legacyAppRedirects,
  allLegalSlugs,
};
