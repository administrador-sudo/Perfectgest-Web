import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import 'app_theme.dart';
import 'asset_screenshot.dart';
import 'brand_palette.dart';
import 'company_legal.dart';
import 'l10n/site_contabilidade_funil_texts.dart';
import 'a1_quality_cert_pop.dart';
import 'funil_conhecer_app_pop.dart';
import 'funil_a1_service.dart';
import 'funil_comprovante_pick.dart';
import 'funil_apresentacao_app.dart';
import 'funil_aws_service.dart';
import 'funil_firestore_service.dart';
import 'funil_pix_ticket_pop.dart';
import 'funil_promo_trilho.dart';
import 'lead_capture_service.dart';
import 'locale_controller.dart';
import 'metallic_site_shell.dart';
import 'seo_meta_stub.dart' if (dart.library.html) 'seo_meta_web.dart' as seo_meta;
import 'site_web_image.dart';
import 'site_public_urls.dart';
import 'site_surface.dart';

const Color kFunilGreen = Color(0xFF3DDC97);
const Color kFunilGreenEscuro = Color(0xFF146C43);

Color funilTextoVerde(BuildContext context) {
  final escuro = FunilVisualScope.maybeOf(context)?.escuro ?? false;
  return escuro ? kFunilGreen : kFunilGreenEscuro;
}
const Color kFunilA1Purple = Color(0xFF7A2E9A);
const Color kFunilBg = Color(0xFFF4F7F5);
const Color kFunilInk = Color(0xFF14211C);
const Color kParceriaNavy = Color(0xFF1A1A1A);
const Color kParceriaGreen = Color(0xFFC6A15B);
const Color kParceriaInk = Color(0xFF1A1408);
const Color kParceriaBg = Color(0xFFE8E8E8);
const String _kParceriaWhatsApp =
    'Olá! Sou prestador de serviços em Caxias do Sul, vim pelo site da PerfectGest e quero saber mais sobre o app Orçamentos e a contabilidade.';

const String kFunilImgDir = 'IMAGENS_APP/IMAGENS NOVA PAGE';

class FunilImg {
  static const welcome = '$kFunilImgDir/Screenshot_20260825-190957.jpg';
  static const accountant = '$kFunilImgDir/Screenshot_20260825-191019.jpg';
  static const mei = '$kFunilImgDir/Screenshot_20260825-191024.jpg';
  static const tabletNfe = '$kFunilImgDir/Screenshot_20260826-094155.jpg';
  static const home = '$kFunilImgDir/Screenshot_20261008-165617.jpg';
  static const close = '$kFunilImgDir/Screenshot_20261008-165716.jpg';
  static const duties = '$kFunilImgDir/Screenshot_20261008-165743.jpg';
  static const menu = '$kFunilImgDir/Screenshot_20261008-165818.jpg';
  static const invoices = '$kFunilImgDir/Screenshot_20261008-165926.jpg';
  static const phoneNfe = '$kFunilImgDir/phone_nfe.jpeg';
  static const qualityCert = '$kFunilImgDir/certificado_quality.png';
}

class FunilImgExtra {
  const FunilImgExtra({required this.asset, required this.captionId});
  final String asset;
  final String captionId;
}

class FunilImgMap {
  const FunilImgMap({
    required this.welcome,
    required this.accountant,
    required this.mei,
    required this.tabletNfe,
    required this.home,
    required this.close,
    required this.duties,
    required this.menu,
    required this.invoices,
    required this.phoneNfe,
    required this.qualityCert,
    this.extras = const <FunilImgExtra>[],
  });

  final String welcome;
  final String accountant;
  final String mei;
  final String tabletNfe;
  final String home;
  final String close;
  final String duties;
  final String menu;
  final String invoices;
  final String phoneNfe;
  final String qualityCert;
  final List<FunilImgExtra> extras;

  static const padrao = FunilImgMap(
    welcome: FunilImg.welcome,
    accountant: FunilImg.accountant,
    mei: FunilImg.mei,
    tabletNfe: FunilImg.tabletNfe,
    home: FunilImg.home,
    close: FunilImg.close,
    duties: FunilImg.duties,
    menu: FunilImg.menu,
    invoices: FunilImg.invoices,
    phoneNfe: FunilImg.phoneNfe,
    qualityCert: FunilImg.qualityCert,
  );
}

class FunilEscritorioPerfil {
  const FunilEscritorioPerfil({
    required this.id,
    required this.rota,
    this.imagens = FunilImgMap.padrao,
    this.enviaCadastroNuvem = true,
    this.destinoCadastro = 'firebase',
    this.legendasPt = const <String, String>{},
    this.legendasEn = const <String, String>{},
    this.legendasEs = const <String, String>{},
    this.textosPt = const <String, String>{},
    this.textosEn = const <String, String>{},
    this.textosEs = const <String, String>{},
  });

  final String id;
  final String rota;
  final FunilImgMap imagens;
  final bool enviaCadastroNuvem;
  /// `firebase` = PerfectGest; `aws` = SPE Escritorio001.
  final String destinoCadastro;
  final Map<String, String> legendasPt;
  final Map<String, String> legendasEn;
  final Map<String, String> legendasEs;
  final Map<String, String> textosPt;
  final Map<String, String> textosEn;
  final Map<String, String> textosEs;

  String captionOf(String languageCode, String id, String fallback) {
    final map = switch (languageCode) {
      'en' => legendasEn,
      'es' => legendasEs,
      _ => legendasPt,
    };
    final v = map[id];
    if (v == null || v.isEmpty) return fallback;
    return v;
  }

  String? textoOf(String languageCode, String id) {
    final map = switch (languageCode) {
      'en' => textosEn,
      'es' => textosEs,
      _ => textosPt,
    };
    final v = map[id];
    if (v == null || v.isEmpty) return null;
    return v;
  }

  static const perfectgest = kFunilPerfectGestApresentacao;
}

const List<({String id, double monthly, bool highlight})> kFunilTiers =
    <({String id, double monthly, bool highlight})>[
  (id: 'emissor_nf', monthly: 480, highlight: false),
  (id: 'cnpj_tecnico', monthly: 0, highlight: false),
  (id: 'mei', monthly: 40.00, highlight: false),
  (id: 'fidelizado', monthly: 40.00, highlight: false),
  (id: 'essencial', monthly: 180.00, highlight: true),
  (id: 'standard', monthly: 280.00, highlight: false),
  (id: 'avancado', monthly: 380.00, highlight: false),
];

const double kFunilMeiAnual = 456.99;
const double kFunilMeiFidelizadoMes = 38.33;
const double kFunilMeiFidelizadoPct = 35.8;

const double kFunilIrAno = 49.99;
const double kFunilA1De = 215.00;
const double kFunilA1Ano = 119.99;
const int kFunilA1DescontoPct = 44;
const int kFunilPromoDescontoPct = 33;
const double kFunilAbertura = 490.00;
const double kFunilTransformacao = 350.00;
const double kFunilViabilidade = 100.00;
const Set<String> kEnquadramentoAvulso = {
  'abertura',
  'transformacao_mei_me',
  'viabilidade',
};

bool _tierIsFidelizado(String id) => id == 'fidelizado';
bool _tierIsCnpjTecnico(String id) => id == 'cnpj_tecnico';
bool _tierIsEmissorNf(String id) => id == 'emissor_nf';
bool _tierIsMei(String id) => id == 'mei' || _tierIsFidelizado(id);

double _cobradoFaixa(({String id, double monthly, bool highlight}) t) =>
    _tierIsFidelizado(t.id) ? kFunilMeiAnual : t.monthly;

/// Preço de tabela só para exibição (33% já no valor cobrado). Não usar no PIX.
double _precoTabelaDe(double cobrado) {
  return double.parse(
    (cobrado / (1 - kFunilPromoDescontoPct / 100)).toStringAsFixed(2),
  );
}

double _precoRiscadoFaixa(({String id, double monthly, bool highlight}) t) {
  if (_tierIsEmissorNf(t.id)) return 673;
  if (_tierIsFidelizado(t.id)) {
    return double.parse(
      (kFunilMeiAnual / (1 - kFunilMeiFidelizadoPct / 100)).toStringAsFixed(2),
    );
  }
  return _precoTabelaDe(_cobradoFaixa(t));
}

String _precoFaixa(
  ({String id, double monthly, bool highlight}) t,
  SiteContabilidadeFunilTexts st,
  String Function(double) brl,
) {
  if (_tierIsCnpjTecnico(t.id)) {
    return '${brl(19.99)}/${st.perMonth}';
  }
  if (_tierIsFidelizado(t.id)) {
    return '${brl(kFunilMeiFidelizadoMes)}/${st.perMonth}';
  }
  return '${brl(t.monthly)}/${st.perMonth}';
}

List<({String id, double monthly, bool highlight})> _tiersOf(String? tipo) {
  if (tipo == 'Emissor de NF') {
    return kFunilTiers.where((t) => _tierIsEmissorNf(t.id)).toList();
  }
  if (tipo == 'CNPJ Técnico') {
    return kFunilTiers.where((t) => _tierIsCnpjTecnico(t.id)).toList();
  }
  if (tipo == 'MEI') {
    return kFunilTiers.where((t) => _tierIsMei(t.id)).toList();
  }
  if (tipo == 'ME') {
    return kFunilTiers
        .where((t) => !_tierIsMei(t.id) && !_tierIsCnpjTecnico(t.id) && !_tierIsEmissorNf(t.id))
        .toList();
  }
  return List<({String id, double monthly, bool highlight})>.of(kFunilTiers);
}

class ContabilidadeFunilPage extends StatefulWidget {
  const ContabilidadeFunilPage({
    super.key,
    this.perfil = FunilEscritorioPerfil.perfectgest,
  });

  final FunilEscritorioPerfil perfil;

  @override
  State<ContabilidadeFunilPage> createState() => _ContabilidadeFunilPageState();
}

class _ContabilidadeFunilPageState extends State<ContabilidadeFunilPage> {
  final _formKey = GlobalKey<FormState>();
  final _planosKey = GlobalKey();
  final _formAnchorKey = GlobalKey();
  final _nomeCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _whatsAppCtrl = TextEditingController();
  final _razaoCtrl = TextEditingController();
  final _cnpjCtrl = TextEditingController();
  final _honeypotCtrl = TextEditingController();

  String? _tipo;
  String? _enquadramento;
  String? _crc;
  String? _faixaId = 'essencial';
  bool _folha = false;
  bool _ir = false;
  bool _a1 = false;
  bool _consent = false;
  bool _submitting = false;
  bool _success = false;
  bool _pixHonorariosInformado = false;
  FunilComprovanteArquivo? _comp;
  String? _errorCode;
  String? _waFalha;

  @override
  void initState() {
    super.initState();
    if (widget.perfil.id == 'Escritorio001') {
      seo_meta.applyContabilidadeEscritorio001SeoMetaTags();
    } else {
      seo_meta.applyContabilidadeFunilSeoMetaTags();
    }
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      if (Uri.base.fragment == 'planos') _scrollTo(_planosKey);
    });
  }

  @override
  void dispose() {
    _nomeCtrl.dispose();
    _emailCtrl.dispose();
    _whatsAppCtrl.dispose();
    _razaoCtrl.dispose();
    _cnpjCtrl.dispose();
    _honeypotCtrl.dispose();
    seo_meta.restoreGlobalSeoMetaTags();
    super.dispose();
  }

  bool get _servicoAvulso =>
      kEnquadramentoAvulso.contains(_enquadramento ?? '');

  double get _precoAvulso {
    switch (_enquadramento) {
      case 'abertura':
        return kFunilAbertura;
      case 'transformacao_mei_me':
        return kFunilTransformacao;
      case 'viabilidade':
        return kFunilViabilidade;
      default:
        return 0;
    }
  }

  bool get _a1PagoAvulso => FunilPixSessao.a1PagoAvulso;

  bool get _incluiA1NoHonorarios => _a1 && !_a1PagoAvulso;

  bool get _meiFidelizado => _tierIsFidelizado(_faixaId ?? '');
  bool get _pedidoCnpjTecnico =>
      _enquadramento == 'cnpj_tecnico' || _tierIsCnpjTecnico(_faixaId ?? '');
  bool get _pedidoEmissorNf =>
      _enquadramento == 'emissor_nf' || _tierIsEmissorNf(_faixaId ?? '');

  double get _faixaMensal {
    for (final t in kFunilTiers) {
      if (t.id == _faixaId) return t.monthly;
    }
    return 0;
  }

  double get _boletoMensal {
    if (_meiFidelizado) return 0;
    return _faixaMensal;
  }

  double get _extrasPrimeiroBoleto =>
      (_incluiA1NoHonorarios ? kFunilA1Ano : 0) + (_ir ? kFunilIrAno : 0);

  double get _primeiroBoleto {
    if (_meiFidelizado) {
      return kFunilMeiAnual + _boletoMensal + _extrasPrimeiroBoleto;
    }
    return _boletoMensal + _extrasPrimeiroBoleto;
  }

  String _itens12(SiteContabilidadeFunilTexts st) {
    if (_meiFidelizado) return '';
    return st.itemHonorarios;
  }

  String _itensPrimeiro(SiteContabilidadeFunilTexts st) {
    final parts = <String>[st.itemHonorarios];
    if (_incluiA1NoHonorarios) parts.add(st.itemA1);
    if (_ir) parts.add(st.itemIr);
    return parts.join(' + ');
  }

  String _brl(double value) {
    return 'R\$ ${value.toStringAsFixed(2).replaceAll('.', ',')}';
  }

  void _setEnquadramento(String id) {
    setState(() => _enquadramento = id);
    if (id == 'mei') {
      _setTipo('MEI');
    } else if (id == 'me') {
      _setTipo('ME');
    } else if (id == 'cnpj_tecnico') {
      setState(() {
        _tipo = 'CNPJ Técnico';
        _crc = 'sem';
        _faixaId = 'cnpj_tecnico';
        _folha = false;
        _ir = false;
        _a1 = false;
      });
    } else if (id == 'emissor_nf') {
      setState(() {
        _tipo = 'Emissor de NF';
        _crc = 'com';
        _faixaId = 'emissor_nf';
        _folha = false;
        _ir = false;
        _a1 = false;
      });
    } else {
      setState(() {
        _tipo = null;
        _crc = null;
        _folha = false;
        _ir = false;
        _a1 = false;
      });
    }
  }

  Future<void> _abrirPixHonorarios(SiteContabilidadeFunilTexts st) async {
    if (_tierIsCnpjTecnico(_faixaId ?? '')) return;
    if (_servicoAvulso) {
      final ok = await showFunilPixTicket(
        context: context,
        titulo: st.enquadramentoNome(_enquadramento!),
        linhas: [
          FunilPixLinha(
            descricao: st.enquadramentoNome(_enquadramento!),
            valor: _precoAvulso,
          ),
        ],
        txidPrefixo: 'SRV',
      );
      if (ok.pago && mounted) {
        setState(() => _pixHonorariosInformado = true);
      }
      return;
    }
    if (_tipo == null || _faixaId == null) {
      setState(() => _errorCode = 'faixa_required');
      return;
    }
    final linhas = <FunilPixLinha>[
      FunilPixLinha(
        descricao: _tierIsEmissorNf(_faixaId!) ? 'Emissor de NF' : st.planName(_faixaId!),
        valor: _meiFidelizado ? kFunilMeiAnual : _faixaMensal,
      ),

      if (_ir) FunilPixLinha(descricao: st.extraIr, valor: kFunilIrAno),
      if (_incluiA1NoHonorarios)
        FunilPixLinha(descricao: st.extraA1, valor: kFunilA1Ano),
    ];
    final ok = await showFunilPixTicket(
      context: context,
      titulo: 'Honorarios / Servicos',
      linhas: linhas,
      txidPrefixo: 'HON',
    );
    if (ok.pago && mounted) {
      setState(() => _pixHonorariosInformado = true);
    }
  }

  String _digits(String raw) => raw.replaceAll(RegExp(r'\D'), '');

  String _comentarioLinha() {
    final st = SiteContabilidadeFunilTexts.of(context);
    if (_servicoAvulso) {
      final line =
          '[CONTABILIDADE] ${st.enquadramentoNome(_enquadramento!)}; '
          '${_brl(_precoAvulso)}; '
          'WhatsApp ${_digits(_whatsAppCtrl.text)}; CNPJ ${_digits(_cnpjCtrl.text)}; '
          'razão social ${_razaoCtrl.text.trim()}';
      return line.length <= 4000 ? line : line.substring(0, 4000);
    }
    if (_tierIsEmissorNf(_faixaId ?? '')) {
      final line =
          '[CONTABILIDADE] Emissor de NF; honorário de R\$ 673,00 por R\$ 480,00; app R\$ 19,99; total R\$ 499,99; 5 por dia e 150 no mês; '
          'WhatsApp ${_digits(_whatsAppCtrl.text)}; CNPJ ${_digits(_cnpjCtrl.text)}; '
          'razão social ${_razaoCtrl.text.trim()}';
      return line.length <= 4000 ? line : line.substring(0, 4000);
    }
    if (_tierIsCnpjTecnico(_faixaId ?? '')) {
      final line =
          '[CONTABILIDADE] CNPJ Técnico; Assinatura do App ${_brl(19.99)}/mês; à vista ${_brl(239.88)}; '
          'WhatsApp ${_digits(_whatsAppCtrl.text)}; CNPJ ${_digits(_cnpjCtrl.text)}; '
          'razão social ${_razaoCtrl.text.trim()}';
      return line.length <= 4000 ? line : line.substring(0, 4000);
    }
    final faixa = _faixaId == null ? '-' : st.planName(_faixaId!);
    final acomp = _tipo == 'MEI'
        ? 'MEI sem contador'
        : (_crc == 'com' ? 'ME com contador' : 'ME sem contador');
    final line =
        '[CONTABILIDADE] ${_tipo ?? '-'}; $acomp; $faixa; honorários ${_meiFidelizado ? '${_brl(kFunilMeiFidelizadoMes)}/mês' : '${_brl(_faixaMensal)}/mês'}; '
        'Folha ${_folha ? 'S por funcionário: 60 no 1º dia 10, 39,99 nos seguintes, 60 na rescisão' : 'N'}; '
        '${_meiFidelizado ? '12x N; ' : '12x S ${_brl(_boletoMensal)}/mês (${_itens12(st)}); '}'
        '1ª NF e boleto ${_brl(_primeiroBoleto)} (${_itensPrimeiro(st)}); '
        'A1 ${_a1 || _a1PagoAvulso ? 'S ${_a1PagoAvulso ? 'PIX avulso' : 'renovação 12 meses'}' : 'N'}; '
        'IR ${_ir ? 'S cobrado no mês do IR do próximo ano' : 'N'}; '
        'cancelamento 30 dias (senão proporcional até cessar); '
        'resposta 1 dia útil; '
        'WhatsApp ${_digits(_whatsAppCtrl.text)}; CNPJ ${_digits(_cnpjCtrl.text)}; '
        'razão social ${_razaoCtrl.text.trim()}';
    return line.length <= 4000 ? line : line.substring(0, 4000);
  }

  String _aceiteEmFmt() {
    final a = DateTime.now();
    String d2(int n) => n.toString().padLeft(2, '0');
    return '${d2(a.day)}/${d2(a.month)}/${a.year} ${d2(a.hour)}:${d2(a.minute)}';
  }

  String _fichaProposta(SiteContabilidadeFunilTexts st) {
    final mensal = _boletoMensal;
    final primeiro = _primeiroBoleto;
    final linhas = <String>[
      st.proposalTitle,
      '${st.fieldName}: ${_nomeCtrl.text.trim()}',
      '${st.fieldEmail}: ${_emailCtrl.text.trim()}',
      '${st.fieldWhatsApp}: ${_whatsAppCtrl.text.trim()}',
      '${st.fieldRazao}: ${_razaoCtrl.text.trim()}',
      '${st.fieldCnpj}: ${_cnpjCtrl.text.trim()}',
      '${st.tipoLabel}: ${_enquadramento == null ? '-' : (_enquadramento == 'emissor_nf' ? 'Emissor de NF' : st.enquadramentoNome(_enquadramento!))}',
      if (_servicoAvulso) '${st.proposalHonorariosLabel}: ${_brl(_precoAvulso)}',
      if (!_servicoAvulso)
        '${st.faixaLabel}: ${_faixaId == null ? '-' : (_tierIsEmissorNf(_faixaId!) ? 'Emissor de NF' : st.planName(_faixaId!))}',
      if (!_servicoAvulso)
        '${st.proposalHonorariosLabel}: ${_meiFidelizado ? '${_brl(kFunilMeiFidelizadoMes)}/${st.perMonth}' : '${_brl(_faixaMensal)}/${st.perMonth}'}',
      if (!_servicoAvulso && _folha) st.extraFolha,
      if (!_servicoAvulso && _ir) '${st.extraIr}: ${_brl(kFunilIrAno)}',
      if (!_servicoAvulso && _incluiA1NoHonorarios)
        '${st.extraA1}: ${_brl(kFunilA1Ano)}',
      if (!_servicoAvulso && _a1PagoAvulso)
        'A1 já no PIX do certificado (nao soma no plano)',
      if (!_servicoAvulso) st.officeTotalLabel,
      if (!_servicoAvulso && _meiFidelizado)
        st.proposalMeiAvista(_brl(kFunilMeiAnual)),
      if (!_servicoAvulso && !_meiFidelizado)
        st.officeTotalHint(_itens12(st), _brl(mensal)),
      if (!_servicoAvulso && !_meiFidelizado)
        st.proposalParcelarHint(_brl(mensal)),
      if (!_servicoAvulso)
        st.proposalFirstNfBoleto(_itensPrimeiro(st), _brl(primeiro)),
      if (!_servicoAvulso && _meiFidelizado)
        st.proposalNfObsMei(_brl(kFunilMeiAnual)),
      if (!_servicoAvulso && !_meiFidelizado) st.proposalNfObs(_brl(mensal)),
      if (!_servicoAvulso && (_incluiA1NoHonorarios || _a1PagoAvulso))
        st.proposalA1Rule,
      if (!_servicoAvulso && _ir) st.proposalIrRule,
      st.proposalRenewal,
      st.proposalCancel,
      st.proposalSla,
      st.proposalAceiteCobranca,
      'Aceite em: ${_aceiteEmFmt()}',
    ];
    final text = linhas.join('\n');
    return text.length <= 8000 ? text : text.substring(0, 8000);
  }

  Future<void> _openExternal(String url) async {
    final uri = Uri.parse(url);
    await launchUrl(uri, mode: LaunchMode.externalApplication);
  }

  Future<void> _openPlay() => _openExternal(kPerfectGestContabilIProductUrl);

  Future<void> _abrirConhecerApp() async {
    final dados = await showFunilConhecerAppPop(context);
    if (dados == null || !mounted) return;
    setState(() {
      _nomeCtrl.text = dados.nome;
      _emailCtrl.text = dados.email;
      _whatsAppCtrl.text = dados.whatsapp;
    });
  }

  Future<void> _openWhatsApp([String? text]) async {
    final uri = text == null || text.isEmpty
        ? Uri.parse('https://wa.me/$kWhatsAppDigits')
        : Uri.parse('https://wa.me/$kWhatsAppDigits').replace(
            queryParameters: <String, String>{'text': text},
          );
    await launchUrl(uri, mode: LaunchMode.externalApplication);
  }

  void _scrollTo(GlobalKey key) {
    final ctx = key.currentContext;
    if (ctx == null) return;
    Scrollable.ensureVisible(
      ctx,
      duration: const Duration(milliseconds: 420),
      curve: Curves.easeOutCubic,
      alignment: 0.08,
    );
  }

  /// A página pública usa o layout da home. O cartão antigo da parceria fica desligado.
  bool get _parceriaLocal => false;

  void _goHome() {
    if (Navigator.of(context).canPop()) {
      Navigator.of(context).pop();
    } else {
      Navigator.of(context).pushReplacementNamed('/');
    }
  }

  void _setTipo(String v) {
    setState(() {
      _tipo = v;
      if (v == 'MEI') {
        _crc = 'sem';
        _folha = false;
        if (_faixaId == null || !_tierIsMei(_faixaId!)) {
          _faixaId = 'mei';
        }
      } else {
        _crc = 'com';
        if (_faixaId == null || _tierIsMei(_faixaId!)) {
          _faixaId = 'essencial';
        }
      }
    });
  }

  String _textoFaixa(SiteContabilidadeFunilTexts st) {
    for (final t in _tiersOf(_tipo)) {
      if (t.id == _faixaId) {
        return '${st.planName(t.id)} · ${_precoFaixa(t, st, _brl)}';
      }
    }
    return '';
  }

  Future<void> _escolherFaixa(SiteContabilidadeFunilTexts st) async {
    final escolhido = await showDialog<String>(
      context: context,
      builder: (ctx) {
        return SimpleDialog(
          title: Text(st.faixaLabel),
          children: [
            for (final t in _tiersOf(_tipo))
              SimpleDialogOption(
                onPressed: () => Navigator.of(ctx).pop(t.id),
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 6),
                  child: Text('${st.planName(t.id)} · ${_precoFaixa(t, st, _brl)}'),
                ),
              ),
          ],
        );
      },
    );
    if (escolhido != null && mounted) setState(() => _faixaId = escolhido);
  }

  Widget _campoFaixa(SiteContabilidadeFunilTexts st) {
    return InkWell(
      onTap: _submitting ? null : () => _escolherFaixa(st),
      child: InputDecorator(
        isEmpty: _textoFaixa(st).isEmpty,
        decoration: InputDecoration(
          labelText: st.faixaLabel,
          border: const OutlineInputBorder(),
          contentPadding: const EdgeInsets.fromLTRB(12, 14, 4, 14),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(
              child: SizedBox(
                height: 40,
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    _textoFaixa(st),
                    maxLines: 2,
                    softWrap: true,
                    style: const TextStyle(fontSize: 14, height: 1.25),
                  ),
                ),
              ),
            ),
            const Icon(Icons.arrow_drop_down),
          ],
        ),
      ),
    );
  }

  bool _formPronto() {
    setState(() => _errorCode = null);
    if (_enquadramento == null) {
      setState(() => _errorCode = 'tipo_required');
      return false;
    }
    if (_servicoAvulso) {
      if (!_consent) {
        setState(() => _errorCode = 'consent_required');
        return false;
      }
      if (!(_formKey.currentState?.validate() ?? false)) return false;
      return true;
    }
    if (_tipo == null) {
      setState(() => _errorCode = 'tipo_required');
      return false;
    }
    if (_tipo == 'ME' && _crc == null) {
      setState(() => _errorCode = 'crc_required');
      return false;
    }
    if (_faixaId == null) {
      setState(() => _errorCode = 'faixa_required');
      return false;
    }
    if (!_consent) {
      setState(() => _errorCode = 'consent_required');
      return false;
    }
    if (!(_formKey.currentState?.validate() ?? false)) return false;
    return true;
  }

  Future<void> _openProposal(SiteContabilidadeFunilTexts st) async {
    if (_submitting) return;
    if (!_formPronto()) return;
    if (!_tierIsCnpjTecnico(_faixaId ?? '') && !_pixHonorariosInformado) {
      setState(() => _errorCode = 'pix_required');
      return;
    }
    if (!_tierIsCnpjTecnico(_faixaId ?? '') && _comp == null) {
      setState(() => _errorCode = 'comprovante_required');
      return;
    }
    final mensal = _boletoMensal;
    final primeiro = _primeiroBoleto;
    await showDialog<void>(
      context: context,
      builder: (ctx) {
        return Dialog(
              backgroundColor: Colors.transparent,
              insetPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
              child: SiteRaisedBlock(
                padding: const EdgeInsets.all(20),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 480, maxHeight: 640),
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Text(st.proposalTitle, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 18)),
                        const SizedBox(height: 12),
                        _resumoLinha(st.fieldName, _nomeCtrl.text.trim()),
                        _resumoLinha(st.fieldEmail, _emailCtrl.text.trim()),
                        _resumoLinha(st.fieldWhatsApp, _whatsAppCtrl.text.trim()),
                        _resumoLinha(st.fieldRazao, _razaoCtrl.text.trim()),
                        _resumoLinha(st.fieldCnpj, _cnpjCtrl.text.trim()),
                        _resumoLinha(
                          st.tipoLabel,
                          _enquadramento == null
                              ? '-'
                              : st.enquadramentoNome(_enquadramento!),
                        ),
                        if (!_servicoAvulso)
                          _resumoLinha(st.faixaLabel, st.planName(_faixaId!)),
                        _resumoLinha(
                          st.proposalHonorariosLabel,
                          _servicoAvulso
                              ? _brl(_precoAvulso)
                              : (_tierIsCnpjTecnico(_faixaId ?? '')
                                  ? '${_brl(19.99)}/${st.perMonth}'
                                  : (_meiFidelizado
                                      ? '${_brl(kFunilMeiFidelizadoMes)}/${st.perMonth}'
                                      : '${_brl(_faixaMensal)}/${st.perMonth}')),
                        ),
                        if (!_servicoAvulso && _folha)
                          Padding(
                            padding: const EdgeInsets.only(bottom: 6),
                            child: Text(st.extraFolha, style: const TextStyle(fontSize: 13, height: 1.35)),
                          ),
                        if (!_servicoAvulso && _ir)
                          _resumoLinha(st.extraIr, _brl(kFunilIrAno)),
                        if (!_servicoAvulso && _incluiA1NoHonorarios)
                          _resumoLinha(st.extraA1, _brl(kFunilA1Ano)),
                        if (!_servicoAvulso && _a1PagoAvulso)
                          _resumoLinha('A1', 'já no PIX do certificado'),
                        if (!_servicoAvulso) ...[
                        const SizedBox(height: 8),
                        Text(st.officeTotalLabel, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 14)),
                        if (_meiFidelizado) ...[
                          Text(
                            st.proposalMeiAvista(_brl(kFunilMeiAnual)),
                            style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600, height: 1.35),
                          ),
                        ],
                        if (!_meiFidelizado) ...[
                          Text(
                            st.officeTotalHint(_itens12(st), _brl(mensal)),
                            style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600, height: 1.35),
                          ),
                          const SizedBox(height: 8),
                          Text(st.proposalParcelarHint(_brl(mensal)), style: const TextStyle(fontSize: 13, height: 1.35)),
                        ],
                        const SizedBox(height: 6),
                        _fraseRelevo(st.proposalFirstNfBoleto(_itensPrimeiro(st), _brl(primeiro))),
                        const SizedBox(height: 8),
                        _fraseRelevo(
                          _meiFidelizado
                              ? st.proposalNfObsMei(_brl(kFunilMeiAnual))
                              : st.proposalNfObs(_brl(mensal)),
                        ),
                        if (_incluiA1NoHonorarios || _a1PagoAvulso) ...[
                          const SizedBox(height: 6),
                          Text(st.proposalA1Rule, style: const TextStyle(fontSize: 13, height: 1.35)),
                        ],
                        if (_ir) ...[
                          const SizedBox(height: 6),
                          Text(st.proposalIrRule, style: const TextStyle(fontSize: 13, height: 1.35)),
                        ],
                        ],
                        const SizedBox(height: 8),
                        Text(st.proposalRenewal, style: const TextStyle(fontSize: 13, height: 1.4)),
                        const SizedBox(height: 6),
                        Text(st.proposalCancel, style: const TextStyle(fontSize: 13, height: 1.4)),
                        const SizedBox(height: 6),
                        Text(st.proposalSla, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700)),
                        const SizedBox(height: 12),
                        Text(
                          st.proposalAceiteCobranca,
                          style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w800, height: 1.35),
                        ),
                        const SizedBox(height: 16),
                        sitePrimaryActionButton(
                          context: context,
                          label: st.proposalSend,
                          onPressed: () {
                            Navigator.of(ctx).pop();
                            _submit(st);
                          },
                        ),
                        TextButton(
                          onPressed: () => Navigator.of(ctx).pop(),
                          child: Text(st.proposalBack),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            );
      },
    );
  }

  Widget _fraseRelevo(String text) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: const Color(0xFFF5E6C8),
        border: Border.all(color: kFunilGreen, width: 1.5),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        text,
        style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w800, height: 1.35),
      ),
    );
  }

  Widget _resumoLinha(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Text('$label: $value', style: const TextStyle(fontSize: 13, height: 1.35)),
    );
  }

  Future<void> _submit(SiteContabilidadeFunilTexts st) async {
    if (_submitting) return;
    if (!widget.perfil.enviaCadastroNuvem) {
      setState(() {
        _errorCode = 'cadastro_escritorio_pendente';
        _waFalha =
            'Pedido de contabilidade. Nome ${_nomeCtrl.text.trim()}. WhatsApp ${_digits(_whatsAppCtrl.text)}.';
      });
      return;
    }
    setState(() {
      _submitting = true;
      _waFalha = null;
    });
    final comentario = _comentarioLinha();
    final ficha = _fichaProposta(st);
    final locale = Localizations.localeOf(context).toLanguageTag();
    var result = const LeadCaptureResult(ok: false, errorMessage: 'server_error');
    final aws = widget.perfil.destinoCadastro == 'aws';
    try {
      result = aws
          ? await FunilAwsService.submitLead(
        nome: _nomeCtrl.text,
        email: _emailCtrl.text,
        whatsapp: _digits(_whatsAppCtrl.text),
        cnpj: _digits(_cnpjCtrl.text),
        razaoSocial: _razaoCtrl.text,
        regime: _pedidoCnpjTecnico ? 'TECNICO' : (_pedidoEmissorNf ? 'EMISSOR' : (_tipo ?? (_enquadramento ?? ''))),
        faixa: _servicoAvulso ? (_enquadramento ?? '') : (_faixaId ?? ''),
        boletoHonorarios: _pedidoCnpjTecnico
            ? 0
            : (_servicoAvulso
                ? _precoAvulso
                : (_meiFidelizado ? kFunilMeiAnual : _boletoMensal)),
        primeiroBoleto: _pedidoCnpjTecnico
            ? 0
            : (_servicoAvulso ? _precoAvulso : _primeiroBoleto),
        enquadramento: _enquadramento ?? '',
        fichaProposta: ficha,
        aceiteCobranca: !_pedidoCnpjTecnico,
        folha: _folha,
        ir: _ir,
        a1: _a1 || _a1PagoAvulso,
        pixA1Informado: _a1PagoAvulso,
        consent: _consent,
        locale: locale,
        pixHonorariosInformado: _pixHonorariosInformado,
        valorPixHonorarios: _pixHonorariosInformado
            ? (_servicoAvulso ? _precoAvulso : _primeiroBoleto)
            : 0,
        websiteHoneypot: _honeypotCtrl.text,
        comprovanteNome: _comp?.nome ?? '',
        comprovanteMime: _comp?.mime ?? '',
        comprovanteBase64: _comp?.base64 ?? '',
      )
          : await FunilFirestoreService.submit(
        nome: _nomeCtrl.text,
        email: _emailCtrl.text,
        whatsapp: _digits(_whatsAppCtrl.text),
        cnpj: _digits(_cnpjCtrl.text),
        razaoSocial: _razaoCtrl.text,
        regime: _pedidoCnpjTecnico ? 'TECNICO' : (_pedidoEmissorNf ? 'EMISSOR' : (_tipo ?? (_enquadramento ?? ''))),
        faixa: _servicoAvulso ? (_enquadramento ?? '') : (_faixaId ?? ''),
        boletoHonorarios: _pedidoCnpjTecnico
            ? 0
            : (_servicoAvulso
                ? _precoAvulso
                : (_meiFidelizado ? kFunilMeiAnual : _boletoMensal)),
        primeiroBoleto: _pedidoCnpjTecnico
            ? 0
            : (_servicoAvulso ? _precoAvulso : _primeiroBoleto),
        enquadramento: _enquadramento ?? '',
        fichaProposta: ficha,
        aceiteCobranca: !_pedidoCnpjTecnico,
        folha: _folha,
        ir: _ir,
        a1: _a1 || _a1PagoAvulso,
        pixA1Informado: _a1PagoAvulso,
        consent: _consent,
        locale: locale,
        pixHonorariosInformado: _pixHonorariosInformado,
        valorPixHonorarios: _pixHonorariosInformado
            ? (_servicoAvulso ? _precoAvulso : _primeiroBoleto)
            : 0,
        websiteHoneypot: _honeypotCtrl.text,
        comprovanteNome: _comp?.nome ?? '',
        comprovanteMime: _comp?.mime ?? '',
        comprovanteBase64: _comp?.base64 ?? '',
      );
    } finally {
      if (mounted) {
        setState(() {
          _submitting = false;
          if (result.ok) {
            _success = true;
            _waFalha = null;
          } else {
            _errorCode = result.errorMessage ?? 'server_error';
            _waFalha = comentario;
          }
        });
      }
    }
    if (result.ok) {
      await _openWhatsApp(comentario);
    }
  }

  ThemeData _temaDoAparelho(bool escuro) {
    final brightness = escuro ? Brightness.dark : Brightness.light;
    final scheme = ColorScheme.fromSeed(
      seedColor: kFunilGreen,
      brightness: brightness,
    ).copyWith(
      primary: kFunilGreen,
      onPrimary: const Color(0xFF062117),
      surface: escuro ? const Color(0xFF171E1B) : Colors.white,
      onSurface: escuro ? const Color(0xFFF4F7F5) : const Color(0xFF121816),
    );
    final textoVerde = escuro ? kFunilGreen : kFunilGreenEscuro;
    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: scheme,
      scaffoldBackgroundColor: escuro ? const Color(0xFF0C1210) : kFunilBg,
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(foregroundColor: textoVerde),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: textoVerde,
          side: BorderSide(color: textoVerde),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final escuro = MediaQuery.platformBrightnessOf(context) == Brightness.dark;
    return FunilVisualScope(
      escuro: escuro,
      child: Theme(
        data: _temaDoAparelho(escuro),
        child: Builder(builder: _buildFunil),
      ),
    );
  }

  Widget _buildFunil(BuildContext context) {
    final st = SiteContabilidadeFunilTexts.of(context);
    final lang = Localizations.localeOf(context).languageCode;
    String cap(String id) => widget.perfil.captionOf(lang, id, st.shotCaption(id));
    String? lead(String id) => widget.perfil.textoOf(lang, id);
    final narrow = MediaQuery.sizeOf(context).width < 720;
    final cs = Theme.of(context).colorScheme;

    return Semantics(
      label: st.semanticsLabel,
      child: SiteBackgroundShell(
        child: Scaffold(
          backgroundColor: _parceriaLocal ? kParceriaBg : Colors.transparent,
          floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
          floatingActionButton: narrow
              ? Padding(
                  padding: const EdgeInsets.only(bottom: kFunilPromoRodapeReserva),
                  child: SizedBox(
                  height: 48,
                  child: FloatingActionButton.extended(
                    backgroundColor: _parceriaLocal ? kParceriaGreen : cs.primary,
                    foregroundColor: _parceriaLocal ? kParceriaInk : cs.onPrimary,
                    onPressed: () => _openWhatsApp(),
                    icon: const Icon(Icons.chat_rounded),
                    label: Text(st.whatsAppFab),
                  ),
                ),
                )
              : null,
          body: Column(
            children: [
              _FunilHeader(
                st: st,
                parceria: _parceriaLocal,
                onBack: seo_meta.leaveToSiteHome,
              ),
              const _BannerVirada(),
              Expanded(
                child: SingleChildScrollView(
                  padding: EdgeInsets.fromLTRB(
                    FunilPromoTrilho.recuoConteudo(context, narrow),
                    20,
                    narrow ? 16 : 24,
                    48,
                  ),
                  child: Center(
                    child: ConstrainedBox(
                      constraints: BoxConstraints(maxWidth: _parceriaLocal ? 1080 : 1040),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          _HeroBlock(
                            st: st,
                            parceria: _parceriaLocal,
                            img: widget.perfil.imagens,
                            cap: cap,
                            lead: lead,
                            onKnowApp: _abrirConhecerApp,
                            onAssinarPlano: () => _scrollTo(_formAnchorKey),
                            onSeePlans: () => _scrollTo(_planosKey),
                          ),
                          const SizedBox(height: 28),
                          _SectionCard(
                            title: st.proofTitle,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                if (!_parceriaLocal) ...[
                                  Center(
                                    child: LayoutBuilder(
                                      builder: (context, constraints) {
                                        final teto = narrow ? constraints.maxWidth : 420.0;
                                        final largura = constraints.maxWidth > teto
                                            ? teto
                                            : constraints.maxWidth;
                                        return _brasaoDoModo(context, width: largura);
                                      },
                                    ),
                                  ),
                                  const SizedBox(height: 12),
                                ],
                                Text(st.proofBody),
                                const SizedBox(height: 12),
                                _FunilShot(asset: widget.perfil.imagens.accountant, caption: cap('accountant'), lead: lead('accountant')),
                              ],
                            ),
                          ),
                          const SizedBox(height: 20),
                          _SectionCard(
                            title: st.featuresTitle,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                for (final f in st.features)
                                  Padding(
                                    padding: const EdgeInsets.only(bottom: 8),
                                    child: Row(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text('·  ', style: TextStyle(color: funilTextoVerde(context), fontWeight: FontWeight.w800)),
                                        Expanded(child: Text(f)),
                                      ],
                                    ),
                                  ),
                                const SizedBox(height: 8),
                                _FunilShot(asset: widget.perfil.imagens.menu, caption: cap('menu'), lead: lead('menu')),
                              ],
                            ),
                          ),
                          const SizedBox(height: 20),
                          _SectionCard(
                            title: st.stepsTitle,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                _Step(title: st.stepATitle, body: st.stepABody),
                                _Step(title: st.stepBTitle, body: st.stepBBody),
                                _Step(title: st.stepCTitle, body: st.stepCBody),
                                const SizedBox(height: 8),
                                _FunilShot(asset: widget.perfil.imagens.mei, caption: cap('mei'), lead: lead('mei')),
                              ],
                            ),
                          ),
                          const SizedBox(height: 20),
                          KeyedSubtree(
                            key: _planosKey,
                            child: _PlansTable(
                              st: st,
                              brl: _brl,
                              img: widget.perfil.imagens,
                              enviaCadastroNuvem: widget.perfil.enviaCadastroNuvem,
                              destinoCadastro: widget.perfil.destinoCadastro,
                              onPixA1Pago: () => setState(() => _a1 = false),
                              a1PrefillOf: () => FunilA1Prefill(
                                nome: _nomeCtrl.text,
                                email: _emailCtrl.text,
                                telefone: _whatsAppCtrl.text,
                                cnpj: _cnpjCtrl.text,
                                razao: _razaoCtrl.text,
                              ),
                              onChoose: (id) {
                                setState(() {
                                  _faixaId = id;
                                  if (_tierIsEmissorNf(id)) {
                                    _tipo = 'Emissor de NF';
                                    _crc = 'com';
                                  } else if (_tierIsCnpjTecnico(id)) {
                                    _tipo = 'CNPJ Técnico';
                                    _crc = 'sem';
                                  } else if (_tierIsMei(id)) {
                                    _tipo = 'MEI';
                                    _crc = 'sem';
                                  } else {
                                    _tipo = 'ME';
                                    _crc = 'com';
                                  }
                                });
                                _scrollTo(_formAnchorKey);
                              },
                            ),
                          ),
                          const SizedBox(height: 20),
                          _formAndCard(st),
                          const SizedBox(height: 20),
                          _DemoBlock(st: st, img: widget.perfil.imagens, cap: cap, lead: lead, onKnowApp: _abrirConhecerApp),
                          const SizedBox(height: 20),
                          _FaqBlock(st: st),
                          const SizedBox(height: 28),
                          _FunilFooter(st: st, onHome: _goHome),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              FunilPromoTrilho(
                texto: st.promoTrilhoTexto,
                texto2: st.promoTrilhoTexto2,
                selo: st.promoTrilhoSelo,
                jaNoPreco: st.promoTrilhoJaNoPreco,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _formAndCard(SiteContabilidadeFunilTexts st) {
    final form = KeyedSubtree(
      key: _formAnchorKey,
      child: _success
          ? _SuccessCard(
              st: st,
              parceria: _parceriaLocal,
              email: _emailCtrl.text.trim(),
              playUrl: kPerfectGestContabilIProductUrl,
              onPlay: _openPlay,
              onHome: _goHome,
              onCafe: () => _openWhatsApp(_kParceriaWhatsApp),
            )
          : _buildForm(st),
    );
    if (!_parceriaLocal) return form;
    final card = _ParceriaCard(st: st);
    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth < 840) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [form, const SizedBox(height: 16), card],
          );
        }
        return Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(flex: 3, child: form),
            const SizedBox(width: 16),
            Expanded(flex: 2, child: card),
          ],
        );
      },
    );
  }

  Widget _buildForm(SiteContabilidadeFunilTexts st) {
    return _SectionCard(
      title: st.formTitle,
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(st.formLead),
            const SizedBox(height: 8),
            Text(st.urgencyNote, style: const TextStyle(fontSize: 13, height: 1.4)),
            const SizedBox(height: 16),
            _field(
              controller: _nomeCtrl,
              label: st.fieldName,
              keyboard: TextInputType.name,
              validator: (v) => (v ?? '').trim().length < 2 ? st.errorForCode('name_invalid') : null,
            ),
            const SizedBox(height: 12),
            _field(
              controller: _emailCtrl,
              label: st.fieldEmail,
              keyboard: TextInputType.emailAddress,
              validator: (v) {
                final t = (v ?? '').trim();
                if (!t.contains('@') || !t.contains('.')) return st.errorForCode('email_invalid');
                return null;
              },
            ),
            const SizedBox(height: 12),
            _field(
              controller: _whatsAppCtrl,
              label: st.fieldWhatsApp,
              keyboard: TextInputType.phone,
              validator: (v) => _digits(v ?? '').length < 10 ? st.errorForCode('whatsapp_invalid') : null,
            ),
            const SizedBox(height: 12),
            _field(
              controller: _razaoCtrl,
              label: st.fieldRazao,
              keyboard: TextInputType.text,
              validator: (v) => (v ?? '').trim().length < 2 ? st.errorForCode('razao_invalid') : null,
            ),
            const SizedBox(height: 12),
            _field(
              controller: _cnpjCtrl,
              label: st.fieldCnpj,
              keyboard: TextInputType.number,
              validator: (v) {
                final d = _digits(v ?? '');
                if (_servicoAvulso) {
                  if (d.isNotEmpty && d.length != 14) {
                    return st.errorForCode('cnpj_invalid');
                  }
                  return null;
                }
                return d.length != 14 ? st.errorForCode('cnpj_invalid') : null;
              },
            ),
            const SizedBox(height: 16),
            PopupMenuButton<String>(
              enabled: !_submitting,
              tooltip: st.tipoLabel,
              initialValue: _enquadramento,
              position: PopupMenuPosition.under,
              onSelected: _setEnquadramento,
              itemBuilder: (ctx) => [
                for (final id in const [
                  'emissor_nf',
                  'cnpj_tecnico',
                  'mei',
                  'me',
                  'abertura',
                  'transformacao_mei_me',
                  'viabilidade',
                ])
                  PopupMenuItem(
                    value: id,
                    child: Text(
                      id == 'emissor_nf' ? 'Emissor de NF' : st.enquadramentoQuadro(id),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(fontSize: 13, height: 1.3),
                    ),
                  ),
              ],
              child: InputDecorator(
                isEmpty: _enquadramento == null,
                decoration: InputDecoration(
                  labelText: st.tipoLabel,
                  border: const OutlineInputBorder(),
                  contentPadding: const EdgeInsets.fromLTRB(12, 12, 8, 12),
                  suffixIcon: const Icon(Icons.arrow_drop_down),
                ),
                child: SizedBox(
                  height: 44,
                  width: double.infinity,
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      _enquadramento == null ? '' : st.enquadramentoQuadro(_enquadramento!),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(fontSize: 13, height: 1.3),
                    ),
                  ),
                ),
              ),
            ),
            if (!_servicoAvulso && _tipo == 'ME') ...[
              const SizedBox(height: 8),
              Text(st.crcLabel, style: const TextStyle(fontWeight: FontWeight.w700)),
              Padding(
                padding: const EdgeInsets.only(top: 4, bottom: 2),
                child: Text(st.crcYes),
              ),
              if (st.extrasTitle.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.only(top: 8, bottom: 2),
                  child: Text(st.extrasTitle, style: const TextStyle(fontWeight: FontWeight.w700)),
                ),
              _addonCheck(label: st.extraFolha, value: _folha, onChanged: (v) => setState(() => _folha = v ?? false)),
              _addonCheck(label: st.extraIr, value: _ir, onChanged: (v) => setState(() => _ir = v ?? false)),
              _addonA1(st),
            ],
            if (!_servicoAvulso) ...[
              const SizedBox(height: 8),
              IgnorePointer(
                ignoring: _servicoAvulso,
                child: Opacity(
                  opacity: _servicoAvulso ? 0.4 : 1,
                  child: _campoFaixa(st),
                ),
              ),
              if (_faixaId != null) ...[
                const SizedBox(height: 8),
                Text(
                  st.fraseManterValor,
                  style: const TextStyle(fontSize: 13, height: 1.35),
                ),
              ],
              if (_tipo != 'ME') _addonA1(st),
            ],
            Opacity(
              opacity: 0,
              child: SizedBox(
                height: 0,
                child: TextField(
                  controller: _honeypotCtrl,
                  autofillHints: const [],
                  enableSuggestions: false,
                  autocorrect: false,
                  decoration: const InputDecoration(labelText: 'hp_site'),
                ),
              ),
            ),
            const SizedBox(height: 12),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Checkbox(
                  value: _consent,
                  activeColor: kFunilGreen,
                  onChanged: _submitting ? null : (v) => setState(() => _consent = v ?? false),
                ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.only(top: 10),
                    child: Wrap(
                      children: [
                        Text(st.consentPrefix, style: const TextStyle(fontSize: 13)),
                        InkWell(
                          onTap: () => Navigator.of(context).pushNamed(kSitePrivacyPolicyPath),
                          child: Text(
                            st.consentLinkLabel,
                            style: TextStyle(
                              fontSize: 13,
                              color: funilTextoVerde(context),
                              decoration: TextDecoration.underline,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                        _MarcaPerfectGest(
                          text: st.consentSuffix,
                          style: const TextStyle(fontSize: 13),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            if (_errorCode != null) ...[
              const SizedBox(height: 8),
              Text(
                st.errorForCode(_errorCode!),
                style: const TextStyle(color: Color(0xFFB3261E), fontWeight: FontWeight.w600),
              ),
              if (_waFalha != null) ...[
                const SizedBox(height: 4),
                TextButton(
                  onPressed: () => _openWhatsApp(_waFalha),
                  child: const Text('Falar no WhatsApp'),
                ),
              ],
            ],
            const SizedBox(height: 12),
            if (!_tierIsCnpjTecnico(_faixaId ?? ''))
            OutlinedButton.icon(
              onPressed: _submitting ? null : () => _abrirPixHonorarios(st),
              icon: const Icon(Icons.qr_code_2, size: 18),
              label: const Text(
                'Pagar assinatura do plano (Honorários / Serviços)',
                textAlign: TextAlign.center,
              ),
            ),
            if (_pixHonorariosInformado) ...[
              const SizedBox(height: 8),
              OutlinedButton.icon(
                onPressed: _submitting
                    ? null
                    : () async {
                        try {
                          final arq = await escolherComprovanteFunil();
                          if (arq != null) setState(() => _comp = arq);
                        } on StateError catch (e) {
                          setState(() => _errorCode = e.message);
                        }
                      },
                icon: const Icon(Icons.attach_file, size: 18),
                label: Text(
                  _comp == null ? st.comprovanteAnexar : st.comprovanteTrocar,
                ),
              ),
              if (_comp != null)
                Padding(
                  padding: const EdgeInsets.only(top: 4),
                  child: Text(_comp!.nome, style: const TextStyle(fontSize: 12)),
                ),
            ],
            const SizedBox(height: 16),
            _parceriaLocal
                ? FilledButton(
                    style: FilledButton.styleFrom(
                      backgroundColor: kParceriaGreen,
                      foregroundColor: kParceriaInk,
                      disabledBackgroundColor: kParceriaGreen.withValues(alpha: 0.5),
                      padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 16),
                    ),
                    onPressed: _submitting ? null : () => _openProposal(st),
                    child: Text(
                      _submitting ? st.submittingLabel : st.parceriaSubmit,
                      style: const TextStyle(fontWeight: FontWeight.w800),
                    ),
                  )
                : sitePrimaryActionButton(
                    context: context,
                    label: _submitting ? st.submittingLabel : st.submitLabel,
                    onPressed: _submitting ? () {} : () => _openProposal(st),
                  ),
          ],
        ),
      ),
    );
  }

  Widget _addonA1(SiteContabilidadeFunilTexts st) {
    if (_a1PagoAvulso) {
      return CheckboxListTile(
        contentPadding: EdgeInsets.zero,
        dense: true,
        controlAffinity: ListTileControlAffinity.leading,
        title: const Text('A1 já no PIX do certificado'),
        value: false,
        onChanged: null,
      );
    }
    return _addonCheck(
      label: st.extraA1,
      value: _a1,
      onChanged: (v) => setState(() => _a1 = v ?? false),
    );
  }

  Widget _addonCheck({
    required String label,
    required bool value,
    required ValueChanged<bool?> onChanged,
  }) {
    return CheckboxListTile(
      contentPadding: EdgeInsets.zero,
      dense: true,
      controlAffinity: ListTileControlAffinity.leading,
      title: Text(label),
      value: value,
      activeColor: kFunilGreen,
      onChanged: _submitting ? null : onChanged,
    );
  }

  Widget _field({
    required TextEditingController controller,
    required String label,
    required TextInputType keyboard,
    String? Function(String?)? validator,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboard,
      enabled: !_submitting,
      validator: validator,
      decoration: InputDecoration(
        labelText: label,
        border: const OutlineInputBorder(),
        isDense: true,
      ),
    );
  }
}

class _BannerVirada extends StatelessWidget {
  const _BannerVirada();

  @override
  Widget build(BuildContext context) {
    final escuro = FunilVisualScope.maybeOf(context)?.escuro ?? false;
    return ColoredBox(
      color: escuro ? const Color(0xFF123528) : const Color(0xFFE7F6EE),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
        child: Column(
          children: [
            Text(
              'Até 31 de dezembro de 2026',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: escuro ? kFunilGreen : kFunilGreenEscuro,
                fontWeight: FontWeight.w800,
                fontSize: 12,
                letterSpacing: 0.4,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              'Preços com desconto só até a virada de 2027',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: escuro ? const Color(0xFFF4F7F5) : const Color(0xFF121816),
                fontWeight: FontWeight.w800,
                fontSize: 18,
                height: 1.2,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              'Os valores promocionais valem até essa data. Em 1º de janeiro de 2027, os planos voltam ao preço de tabela.',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: escuro ? const Color(0xFFC5D0CB) : const Color(0xFF3E4A45),
                fontSize: 14,
                height: 1.35,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _FunilHeader extends StatelessWidget {
  const _FunilHeader({required this.st, required this.parceria, required this.onBack});

  final SiteContabilidadeFunilTexts st;
  final bool parceria;
  final VoidCallback onBack;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: parceria ? kParceriaBg : siteHeaderBackground(context),
      elevation: 0,
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(12, 8, 12, 8),
          child: parceria
              ? Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Row(
                      children: [
                        const Flexible(
                          child: Align(
                            alignment: Alignment.centerLeft,
                            child: FittedBox(
                              fit: BoxFit.scaleDown,
                              alignment: Alignment.centerLeft,
                              child: _EscritorioMarca(compact: true),
                            ),
                          ),
                        ),
                        const Spacer(),
                        _LangChip(code: 'pt', label: st.langPt),
                        _LangChip(code: 'en', label: st.langEn),
                        _LangChip(code: 'es', label: st.langEs),
                      ],
                    ),
                    Align(
                      alignment: Alignment.centerLeft,
                      child: TextButton.icon(
                        onPressed: onBack,
                        icon: const Icon(Icons.arrow_back, size: 18),
                        label: Text(st.parceriaBack, maxLines: 1, overflow: TextOverflow.ellipsis),
                        style: TextButton.styleFrom(foregroundColor: kParceriaNavy),
                      ),
                    ),
                  ],
                )
              : Row(
                  children: [
                    siteWebOrAssetImage(
                      assetPath: 'imagens/brasao_lema.jpg',
                      webPath: (FunilVisualScope.maybeOf(context)?.escuro ?? false)
                          ? 'brasao-lema.jpg'
                          : 'brasao-lema-claro.jpg',
                      height: 36,
                      fit: BoxFit.contain,
                    ),
                    const SizedBox(width: 10),
                    TextButton.icon(
                      onPressed: onBack,
                      icon: const Icon(Icons.arrow_back, size: 18),
                      label: const Text('Voltar para a página principal'),
                      style: TextButton.styleFrom(
                        foregroundColor: funilTextoVerde(context),
                        padding: const EdgeInsets.symmetric(horizontal: 8),
                      ),
                    ),
                    const Spacer(),
                    _LangChip(code: 'pt', label: st.langPt),
                    _LangChip(code: 'en', label: st.langEn),
                    _LangChip(code: 'es', label: st.langEs),
                  ],
                ),
        ),
      ),
    );
  }
}

class _LangChip extends StatelessWidget {
  const _LangChip({required this.code, required this.label});

  final String code;
  final String label;

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<Locale?>(
      valueListenable: appLocaleController,
      builder: (context, manual, _) {
        final active = (manual?.languageCode ?? Localizations.localeOf(context).languageCode) == code;
        return Padding(
          padding: const EdgeInsets.only(left: 4),
          child: TextButton(
            onPressed: () => appLocaleController.setLocale(Locale(code)),
            style: TextButton.styleFrom(
              foregroundColor: active ? Theme.of(context).colorScheme.onPrimary : funilTextoVerde(context),
              backgroundColor: active ? Theme.of(context).colorScheme.primary : Colors.transparent,
              minimumSize: const Size(40, 36),
              padding: const EdgeInsets.symmetric(horizontal: 10),
            ),
            child: Text(label, style: const TextStyle(fontWeight: FontWeight.w700)),
          ),
        );
      },
    );
  }
}

Widget _brasaoDoModo(BuildContext context, {required double width}) {
  final escuro = FunilVisualScope.maybeOf(context)?.escuro ?? false;
  return siteWebOrAssetImage(
    assetPath: 'imagens/brasao_lema.jpg',
    webPath: escuro ? 'brasao-lema.jpg' : 'brasao-lema-claro.jpg',
    width: width,
    fit: BoxFit.contain,
  );
}

Widget _botaoHome(
  BuildContext context, {
  required String label,
  required VoidCallback onPressed,
  bool verde = false,
}) {
  final cs = Theme.of(context).colorScheme;
  return FilledButton(
    style: FilledButton.styleFrom(
      backgroundColor: verde ? cs.primary : Colors.transparent,
      foregroundColor: verde ? cs.onPrimary : cs.onSurface,
      side: verde ? BorderSide.none : BorderSide(color: cs.outline),
      shape: const StadiumBorder(),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
    ),
    onPressed: onPressed,
    child: Text(label),
  );
}

class _MarcaPerfectGest extends StatelessWidget {
  const _MarcaPerfectGest({required this.text, required this.style});

  final String text;
  final TextStyle style;

  @override
  Widget build(BuildContext context) {
    const marca = 'PerfectGest';
    final indice = text.indexOf(marca);
    if (indice < 0) return Text(text, style: style);
    final depois = text.substring(indice + marca.length);
    if (depois.startsWith(' Dev')) return Text(text, style: style);
    return Text.rich(
      TextSpan(
        style: style,
        children: [
          TextSpan(text: text.substring(0, indice)),
          const TextSpan(text: 'Perfect'),
          TextSpan(text: 'Gest', style: TextStyle(color: funilTextoVerde(context))),
          TextSpan(text: depois),
        ],
      ),
    );
  }
}

class _HeroBlock extends StatelessWidget {
  const _HeroBlock({
    required this.st,
    required this.parceria,
    required this.img,
    required this.cap,
    required this.lead,
    required this.onKnowApp,
    required this.onAssinarPlano,
    required this.onSeePlans,
  });

  final SiteContabilidadeFunilTexts st;
  final bool parceria;
  final FunilImgMap img;
  final String Function(String id) cap;
  final String? Function(String id) lead;
  final VoidCallback onKnowApp;
  final VoidCallback onAssinarPlano;
  final VoidCallback onSeePlans;

  Widget _textoHome(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _MarcaPerfectGest(
          text: st.brandLabel,
          style: TextStyle(color: cs.onSurface, fontSize: 13, fontWeight: FontWeight.w800),
        ),
        const SizedBox(height: 8),
        Text(
          st.heroHeadline,
          style: TextStyle(color: cs.onSurface, fontSize: 26, fontWeight: FontWeight.w800, height: 1.15),
        ),
        const SizedBox(height: 8),
        Text(
          st.heroHeadlineEmit,
          style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, height: 1.35, color: cs.onSurface.withValues(alpha: 0.82)),
        ),
        const SizedBox(height: 12),
        Text(st.heroLead, style: siteBodyTextStyle(context, fontSize: 13, height: 1.4)),
        const SizedBox(height: 8),
        _MarcaPerfectGest(
          text: st.heroLeadOffice,
          style: siteBodyTextStyle(context, fontSize: 13, height: 1.4).copyWith(fontWeight: FontWeight.w800),
        ),
        const SizedBox(height: 16),
        Wrap(
          spacing: 10,
          runSpacing: 10,
          children: [
            _botaoHome(context, label: st.ctaAssinarPlano, onPressed: onAssinarPlano, verde: true),
            _botaoHome(context, label: st.ctaKnowApp, onPressed: onKnowApp),
            _botaoHome(context, label: st.ctaSeePlans, onPressed: onSeePlans),
          ],
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    if (!parceria) {
      final shot = _FunilShot(asset: img.welcome, caption: cap('welcome'), lead: lead('welcome'));
      return SiteRaisedBlock(
        goldIntensity: 0,
        child: LayoutBuilder(
          builder: (context, constraints) {
            final largo = constraints.maxWidth >= 760;
            if (!largo) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _textoHome(context),
                  const SizedBox(height: 16),
                  shot,
                ],
              );
            }
            return Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(child: _textoHome(context)),
                const SizedBox(width: 28),
                SizedBox(width: 320, child: shot),
              ],
            );
          },
        ),
      );
    }
    return SiteRaisedBlock(
      goldIntensity: 0.95,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Center(
            child: siteWebOrAssetImage(
              assetPath: 'imagens/brasao_escritorio.jpg',
              webPath: 'brasao-escritorio.jpg',
              height: 168,
              fit: BoxFit.contain,
            ),
          ),
          const SizedBox(height: 18),
          Align(
            alignment: Alignment.centerLeft,
            child: DecoratedBox(
              decoration: BoxDecoration(
                color: const Color(0xFFF8F1DE),
                borderRadius: BorderRadius.circular(999),
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                child: Text(
                  '📍 ${st.parceriaBadge}',
                  style: const TextStyle(color: kParceriaInk, fontWeight: FontWeight.w700, fontSize: 13),
                ),
              ),
            ),
          ),
          const SizedBox(height: 14),
          Text(
            st.parceriaHeadline,
            style: const TextStyle(color: kParceriaNavy, fontSize: 28, fontWeight: FontWeight.w800, height: 1.2),
          ),
          const SizedBox(height: 12),
          Text(
            st.parceriaLead,
            style: const TextStyle(color: kParceriaNavy, fontSize: 15, height: 1.45),
          ),
          const SizedBox(height: 16),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: [
              sitePrimaryActionButton(context: context, label: st.ctaKnowApp, onPressed: onKnowApp),
              siteMetallicOutlinedButton(
                context: context,
                label: st.ctaAssinarPlano,
                onPressed: onAssinarPlano,
                icon: Icons.assignment_ind_outlined,
              ),
              siteMetallicOutlinedButton(context: context, label: st.ctaSeePlans, onPressed: onSeePlans, icon: Icons.list_alt_rounded),
            ],
          ),
          const SizedBox(height: 16),
          _FunilShot(asset: img.welcome, caption: cap('welcome'), lead: lead('welcome')),
        ],
      ),
    );
  }
}

class _SectionCard extends StatelessWidget {
  const _SectionCard({required this.title, required this.child});

  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return SiteRaisedBlock(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          siteSectionTitle(context, title, accentKey: title, fontSize: 18),
          const SizedBox(height: 10),
          DefaultTextStyle.merge(style: siteBodyTextStyle(context, fontSize: 14.5, height: 1.45), child: child),
        ],
      ),
    );
  }
}

class _Step extends StatelessWidget {
  const _Step({required this.title, required this.body});

  final String title;
  final String body;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: TextStyle(fontWeight: FontWeight.w800, color: funilTextoVerde(context))),
          const SizedBox(height: 4),
          Text(body),
        ],
      ),
    );
  }
}

class _PlansTable extends StatelessWidget {
  const _PlansTable({
    required this.st,
    required this.brl,
    required this.onChoose,
    required this.img,
    this.enviaCadastroNuvem = true,
    this.destinoCadastro = 'firebase',
    this.a1PrefillOf,
    this.onPixA1Pago,
  });

  final SiteContabilidadeFunilTexts st;
  final String Function(double) brl;
  final ValueChanged<String> onChoose;
  final FunilImgMap img;
  final bool enviaCadastroNuvem;
  final String destinoCadastro;
  final FunilA1Prefill Function()? a1PrefillOf;
  final VoidCallback? onPixA1Pago;

  @override
  Widget build(BuildContext context) {
    return _SectionCard(
      title: st.plansTitle,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(st.plansLead),
          const SizedBox(height: 8),
          Text(st.plansMeasure),
          const SizedBox(height: 12),
          for (final t in kFunilTiers.where((t) => _tierIsEmissorNf(t.id))) _planCard(context, t),
          for (final t in kFunilTiers.where((t) => _tierIsCnpjTecnico(t.id))) _planCard(context, t),
          const SizedBox(height: 8),
          Text(st.plansGroupMei, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 15)),
          const SizedBox(height: 8),
          for (final t in kFunilTiers.where((t) => _tierIsMei(t.id))) _planCard(context, t),
          const SizedBox(height: 8),
          Text(st.plansGroupMe, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 15)),
          const SizedBox(height: 8),
          for (final t in kFunilTiers.where((t) => !_tierIsMei(t.id) && !_tierIsCnpjTecnico(t.id) && !_tierIsEmissorNf(t.id))) _planCard(context, t),
          A1QualityCertCard(
            prefillOf: a1PrefillOf,
            onPixA1Pago: onPixA1Pago,
            qualityCertAsset: img.qualityCert,
            enviaCadastroNuvem: enviaCadastroNuvem,
            destinoCadastro: destinoCadastro,
          ),
          const SizedBox(height: 8),
          Text(st.paymentLaterNote, style: const TextStyle(fontSize: 13)),
        ],
      ),
    );
  }

  Widget _planCard(BuildContext context, ({String id, double monthly, bool highlight}) t) {
    final cs = Theme.of(context).colorScheme;
    final destaque = Theme.of(context).brightness == Brightness.dark ? const Color(0xFF143028) : const Color(0xFFE7F6EE);
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: t.highlight ? destaque : cs.surface,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: t.highlight ? kFunilGreen : cs.outline.withValues(alpha: 0.45),
            width: t.highlight ? 1.6 : 1,
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(12, 12, 12, 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(_tierIsEmissorNf(t.id) ? 'Emissor de NF' : st.planName(t.id), style: const TextStyle(fontWeight: FontWeight.w800)),
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      if (!_tierIsCnpjTecnico(t.id))
                        Text(
                          brl(_tierIsFidelizado(t.id) ? 59.99 : _precoRiscadoFaixa(t)),
                          style: const TextStyle(
                            fontSize: 13,
                            color: BrandPalette.silverDark,
                            decoration: TextDecoration.lineThrough,
                          ),
                        ),
                      Text(
                        _precoFaixa(t, st, brl),
                        textAlign: TextAlign.end,
                        style: TextStyle(
                          fontWeight: FontWeight.w800,
                          fontSize: _tierIsFidelizado(t.id) ? 22 : 16,
                        ),
                      ),
                      if (_tierIsCnpjTecnico(t.id))
                        const Text(
                          'À vista no ano R\$ 239,88',
                          textAlign: TextAlign.end,
                          style: TextStyle(fontSize: 12, height: 1.25),
                        )
                      else if (_tierIsFidelizado(t.id)) ...[
                        const SizedBox(height: 2),
                        Text(
                          st.planMeiRenovacao,
                          textAlign: TextAlign.end,
                          style: const TextStyle(fontSize: 12, height: 1.25),
                        ),
                        SizedBox(
                          width: 200,
                          child: Text(
                            st.planMeiDePorFidelidade,
                            textAlign: TextAlign.end,
                            style: const TextStyle(fontSize: 12, height: 1.3),
                          ),
                        ),
                      ] else
                        Text(
                          st.precoDePor(
                            brl(_precoRiscadoFaixa(t)),
                            brl(_cobradoFaixa(t)),
                          ),
                          textAlign: TextAlign.end,
                          style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600, height: 1.25),
                        ),
                      if (!_tierIsCnpjTecnico(t.id)) ...[
                      const SizedBox(height: 6),
                      FunilSeloDescontoVerde(
                        texto: _tierIsEmissorNf(t.id)
                            ? '28,7% OFF'
                            : (_tierIsFidelizado(t.id)
                            ? st.seloFidelizadoAvista
                            : st.seloJaComDesconto(kFunilPromoDescontoPct)),
                      ),
                      ],
                    ],
                  ),
                ],
              ),
              if (t.highlight)
                Padding(
                  padding: const EdgeInsets.only(top: 4),
                  child: Text(st.highlightBadge, style: TextStyle(color: funilTextoVerde(context), fontWeight: FontWeight.w700, fontSize: 12)),
                ),
              const SizedBox(height: 8),
              for (final item in st.planItems(t.id))
                Padding(
                  padding: const EdgeInsets.only(bottom: 6),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('·  ', style: TextStyle(color: funilTextoVerde(context), fontWeight: FontWeight.w800, fontSize: 13, height: 1.35)),
                      Expanded(child: _planItemLines(item)),
                    ],
                  ),
                ),
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: () => onChoose(t.id),
                  child: Text(st.ctaChoosePlan),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _planItemLines(String item) {
    final lines = item.split('\n');
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(lines.first, style: const TextStyle(fontSize: 13, height: 1.35)),
        if (lines.length > 1)
          Text(
            lines[1],
            style: const TextStyle(fontSize: 11, height: 1.3, color: Color(0xFF5A635E)),
          ),
      ],
    );
  }
}

class _SuccessCard extends StatelessWidget {
  const _SuccessCard({
    required this.st,
    required this.parceria,
    required this.email,
    required this.playUrl,
    required this.onPlay,
    required this.onHome,
    required this.onCafe,
  });

  final SiteContabilidadeFunilTexts st;
  final bool parceria;
  final String email;
  final String playUrl;
  final VoidCallback onPlay;
  final VoidCallback onHome;
  final VoidCallback onCafe;

  @override
  Widget build(BuildContext context) {
    return _SectionCard(
      title: parceria ? st.parceriaSuccessTitle : st.successTitle,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Icon(Icons.check_circle_outline_rounded, color: parceria ? kParceriaGreen : kFunilGreen, size: 44),
          const SizedBox(height: 12),
          Text(parceria ? st.parceriaSuccessBody : st.successBody, style: const TextStyle(height: 1.4)),
          if (parceria) ...[
            const SizedBox(height: 16),
            FilledButton(
              style: FilledButton.styleFrom(
                backgroundColor: kParceriaGreen,
                foregroundColor: kParceriaInk,
                padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
              ),
              onPressed: onCafe,
              child: Text(st.parceriaCafeCta, textAlign: TextAlign.center, style: const TextStyle(fontWeight: FontWeight.w800)),
            ),
          ],
          if (!parceria) ...[
            const SizedBox(height: 10),
            Text(st.successPlayNote, style: const TextStyle(height: 1.4, fontWeight: FontWeight.w600)),
            const SizedBox(height: 10),
            Text(
              st.successCopyNote(email),
              style: const TextStyle(height: 1.4, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 16),
            Text(st.playStoreLinkHint, style: const TextStyle(fontSize: 13, height: 1.35)),
            const SizedBox(height: 6),
            InkWell(
              onTap: onPlay,
              child: Text(
                playUrl,
                style: const TextStyle(
                  fontSize: 13,
                  height: 1.35,
                  color: Color(0xFF1A56DB),
                  decoration: TextDecoration.underline,
                ),
              ),
            ),
            const SizedBox(height: 16),
            sitePrimaryActionButton(context: context, label: st.subscribeApp, onPressed: onPlay),
            const SizedBox(height: 8),
          ],
          siteMetallicOutlinedButton(context: context, label: st.backHome, onPressed: onHome, icon: Icons.home_outlined),
        ],
      ),
    );
  }
}

class _EscritorioMarca extends StatelessWidget {
  const _EscritorioMarca({this.compact = false});

  final bool compact;

  @override
  Widget build(BuildContext context) {
    final height = compact ? 42.0 : 64.0;
    final size = compact ? 20.0 : 28.0;
    final name = Text.rich(
      TextSpan(
        children: [
          TextSpan(text: 'Perfect', style: TextStyle(color: kParceriaNavy, fontSize: size, fontWeight: FontWeight.w700, letterSpacing: -0.4)),
          TextSpan(text: 'Gest', style: TextStyle(color: const Color(0xFF4AA969), fontSize: size, fontWeight: FontWeight.w700, letterSpacing: -0.4)),
        ],
      ),
    );
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        siteWebOrAssetImage(
          assetPath: 'imagens/brasao_escritorio.jpg',
          webPath: 'brasao-escritorio.jpg',
          height: height,
          fit: BoxFit.contain,
        ),
        const SizedBox(width: 8),
        if (compact)
          name
        else
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              name,
              const Text('Contabilidade & Soluções', style: TextStyle(color: kParceriaNavy, fontSize: 12, fontWeight: FontWeight.w600)),
            ],
          ),
      ],
    );
  }
}

class _ParceriaCard extends StatelessWidget {
  const _ParceriaCard({required this.st});

  final SiteContabilidadeFunilTexts st;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [
          BoxShadow(color: Color(0x140F172A), blurRadius: 24, offset: Offset(0, 8)),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 20, 20, 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              st.parceriaCardTitle,
              style: const TextStyle(color: kParceriaNavy, fontSize: 18, fontWeight: FontWeight.w800, height: 1.3),
            ),
            const SizedBox(height: 8),
            for (final point in st.parceriaPoints)
              Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Padding(
                      padding: EdgeInsets.only(top: 2),
                      child: Icon(Icons.check_circle, color: kParceriaGreen, size: 18),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(point, style: const TextStyle(color: kParceriaNavy, height: 1.4, fontSize: 14)),
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _FunilShot extends StatelessWidget {
  const _FunilShot({required this.asset, this.caption, this.lead});

  final String asset;
  final String? caption;
  final String? lead;

  @override
  Widget build(BuildContext context) {
    final st = SiteContabilidadeFunilTexts.of(context);
    final title = (caption != null && caption!.isNotEmpty) ? caption! : st.demoTitle;
    final hasLead = lead != null && lead!.isNotEmpty;
    return LayoutBuilder(
      builder: (context, constraints) {
        final available = constraints.maxWidth.isFinite ? constraints.maxWidth : MediaQuery.sizeOf(context).width;
        final phoneW = available < 320 ? available : 320.0;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (caption != null && caption!.isNotEmpty) ...[
              Text(
                caption!,
                style: TextStyle(
                  fontWeight: FontWeight.w800,
                  fontSize: hasLead ? 16 : 13.5,
                  height: 1.25,
                  color: Theme.of(context).colorScheme.onSurface,
                ),
              ),
              if (hasLead) ...[
                const SizedBox(height: 4),
                Text(
                  lead!,
                  style: TextStyle(fontSize: 14, height: 1.35, color: Theme.of(context).colorScheme.onSurface),
                ),
              ],
              const SizedBox(height: 10),
            ],
            Align(
              alignment: Alignment.center,
              child: SizedBox(
                width: phoneW,
                child: Material(
                  color: Colors.transparent,
                  child: InkWell(
                    onTap: () => _showFunilShotPreview(
                      context,
                      asset: asset,
                      title: title,
                      zoomHint: st.zoomHint,
                    ),
                    borderRadius: BorderRadius.circular(22),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(22),
                      child: Stack(
                        children: [
                          buildScreenshotAssetImage(
                            assetPath: asset,
                            fit: BoxFit.fitWidth,
                            width: phoneW,
                          ),
                          const Positioned(
                            right: 8,
                            top: 8,
                            child: Icon(Icons.zoom_out_map_rounded, size: 22, color: kFunilGreen),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}

Future<void> _showFunilShotPreview(
  BuildContext context, {
  required String asset,
  required String title,
  required String zoomHint,
}) {
  final size = MediaQuery.sizeOf(context);
  return showDialog<void>(
    context: context,
    barrierDismissible: true,
    builder: (ctx) {
      return Dialog(
        insetPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: SizedBox(
          width: size.width - 24,
          height: size.height * 0.9,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(12, 4, 4, 0),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(title, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 15)),
                    ),
                    IconButton(
                      onPressed: () => Navigator.of(ctx).pop(),
                      icon: const Icon(Icons.close_rounded, color: kFunilInk),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
                child: Text(
                  zoomHint,
                  style: TextStyle(fontSize: 12, color: kFunilInk.withValues(alpha: 0.65)),
                ),
              ),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(12, 0, 12, 12),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: ColoredBox(
                      color: const Color(0xFFEEF3F0),
                      child: LayoutBuilder(
                        builder: (context, constraints) {
                          return InteractiveViewer(
                            minScale: 1,
                            maxScale: 5,
                            clipBehavior: Clip.hardEdge,
                            boundaryMargin: const EdgeInsets.all(48),
                            child: SizedBox(
                              width: constraints.maxWidth,
                              height: constraints.maxHeight,
                              child: buildScreenshotAssetImage(
                                assetPath: asset,
                                fit: BoxFit.contain,
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    },
  );
}

class _DemoBlock extends StatelessWidget {
  const _DemoBlock({
    required this.st,
    required this.img,
    required this.cap,
    required this.lead,
    required this.onKnowApp,
  });

  final SiteContabilidadeFunilTexts st;
  final FunilImgMap img;
  final String Function(String id) cap;
  final String? Function(String id) lead;
  final VoidCallback onKnowApp;

  @override
  Widget build(BuildContext context) {
    return _SectionCard(
      title: st.demoTitle,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _FunilShot(asset: img.phoneNfe, caption: cap('phoneNfe'), lead: lead('phoneNfe')),
          const SizedBox(height: 16),
          _FunilShot(asset: img.tabletNfe, caption: cap('tabletNfe'), lead: lead('tabletNfe')),
          const SizedBox(height: 16),
          _FunilShot(asset: img.home, caption: cap('home'), lead: lead('home')),
          const SizedBox(height: 16),
          _FunilShot(asset: img.close, caption: cap('close'), lead: lead('close')),
          const SizedBox(height: 16),
          _FunilShot(asset: img.duties, caption: cap('duties'), lead: lead('duties')),
          const SizedBox(height: 16),
          _FunilShot(asset: img.invoices, caption: cap('invoices'), lead: lead('invoices')),
          for (final extra in img.extras) ...[
            const SizedBox(height: 16),
            _FunilShot(asset: extra.asset, caption: cap(extra.captionId), lead: lead(extra.captionId)),
          ],
          const SizedBox(height: 12),
          sitePrimaryActionButton(context: context, label: st.ctaKnowApp, onPressed: onKnowApp),
        ],
      ),
    );
  }
}

class _FaqBlock extends StatelessWidget {
  const _FaqBlock({required this.st});

  final SiteContabilidadeFunilTexts st;

  @override
  Widget build(BuildContext context) {
    return _SectionCard(
      title: st.faqTitle,
      child: Column(
        children: [
          for (final item in st.faq)
            Theme(
              data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
              child: ExpansionTile(
                tilePadding: EdgeInsets.zero,
                title: Text(item.question, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 14.5)),
                children: [
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: Text(item.body),
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

class _FunilFooter extends StatelessWidget {
  const _FunilFooter({required this.st, required this.onHome});

  final SiteContabilidadeFunilTexts st;
  final VoidCallback onHome;

  @override
  Widget build(BuildContext context) {
    Widget appDoc(String label, String url) {
      return TextButton(
        onPressed: () => launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication),
        child: Text(label, style: const TextStyle(fontSize: 13)),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(kCompanyLegalName, style: const TextStyle(fontWeight: FontWeight.w800)),
        const SizedBox(height: 6),
        Text(st.footerLegal, style: const TextStyle(fontSize: 13, height: 1.4)),
        const SizedBox(height: 6),
        Text(st.footerCrc, style: const TextStyle(fontSize: 13, height: 1.4)),
        const SizedBox(height: 8),
        Text('Honorarios: ${st.honorariosEmail}', style: const TextStyle(fontSize: 13)),
        Text('App: ${st.appEmail}', style: const TextStyle(fontSize: 13)),
        const SizedBox(height: 8),
        Wrap(
          children: [
            appDoc(st.footerPrivacyApp, kPerfectGestContabilIPrivacyUrl),
            appDoc(st.footerTerms, kPerfectGestContabilITermsUrl),
            appDoc(st.footerDeletion, kPerfectGestContabilIDeletionUrl),
            appDoc(st.footerFaqApp, kPerfectGestContabilIFaqUrl),
            TextButton(
              onPressed: () => Navigator.of(context).pushNamed(kSitePrivacyPolicyPath),
              child: Text(st.footerPrivacySite, style: const TextStyle(fontSize: 13)),
            ),
          ],
        ),
        TextButton(onPressed: onHome, child: Text(st.backHome)),
      ],
    );
  }
}

class A1QualityCertCard extends StatelessWidget {
  const A1QualityCertCard({
    super.key,
    this.prefillOf,
    this.onPixA1Pago,
    this.qualityCertAsset = FunilImg.qualityCert,
    this.enviaCadastroNuvem = true,
    this.destinoCadastro = 'firebase',
  });

  final FunilA1Prefill Function()? prefillOf;
  final VoidCallback? onPixA1Pago;
  final String qualityCertAsset;
  final bool enviaCadastroNuvem;
  final String destinoCadastro;

  @override
  Widget build(BuildContext context) {
    final st = SiteContabilidadeFunilTexts.of(context);
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surface,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: kFunilA1Purple, width: 1.6),
        ),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(12, 12, 12, 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Image.asset(
                qualityCertAsset,
                height: 44,
                width: 180,
                fit: BoxFit.contain,
                alignment: Alignment.centerLeft,
                filterQuality: FilterQuality.high,
              ),
              const SizedBox(height: 8),
              Text(
                st.a1Seal,
                style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 16),
              ),
              Text(
                st.a1VideoTitle,
                style: const TextStyle(
                  color: kFunilA1Purple,
                  fontWeight: FontWeight.w700,
                  fontSize: 13,
                ),
              ),
              Text(
                st.a1Price,
                style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 16),
              ),
              const SizedBox(height: 8),
              Align(
                alignment: Alignment.centerLeft,
                child: FunilSeloDescontoVerde(
                  texto: st.seloJaComDesconto(kFunilA1DescontoPct),
                ),
              ),
              const SizedBox(height: 8),
              Text(st.a1Body, style: const TextStyle(fontSize: 13, height: 1.35)),
              const SizedBox(height: 12),
              FilledButton(
                style: FilledButton.styleFrom(
                  backgroundColor: kFunilA1Purple,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                ),
                onPressed: () async {
                  final pix = await showFunilPixTicket(
                    context: context,
                    titulo: 'Certificado A1 QualityCert',
                    linhas: const [
                      FunilPixLinha(
                        descricao: 'Certificado A1 QualityCert',
                        valor: kFunilA1Ano,
                      ),
                    ],
                    txidPrefixo: 'A1',
                  );
                  if (!context.mounted || !pix.pago) return;
                  FunilPixSessao.a1PagoAvulso = true;
                  onPixA1Pago?.call();
                  await showA1QualityCertPop(
                    context,
                    prefill: prefillOf?.call() ?? const FunilA1Prefill(),
                    enviaCadastroNuvem: enviaCadastroNuvem,
                    destinoCadastro: destinoCadastro,
                  );
                },
                child: Text(
                  st.a1BuyCta,
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontWeight: FontWeight.w700, height: 1.25),
                ),
              ),
              TextButton(
                onPressed: () =>
                    Navigator.of(context).pushNamed(kCertificadoA1Path),
                child: Text(
                  st.a1PageLink,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: kFunilA1Purple,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
