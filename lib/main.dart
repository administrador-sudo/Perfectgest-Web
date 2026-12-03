import 'package:flutter_web_plugins/flutter_web_plugins.dart';
import 'web_cookie_consent_stub.dart' if (dart.library.html) 'web_cookie_consent_web.dart' as cookie_consent;
import 'dart:math' as math;
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';

import 'app_legal_urls.dart';
import 'app_theme.dart';
import 'asset_screenshot.dart';
import 'brand_palette.dart';
import 'company_legal.dart';
import 'l10n/app_localizations.dart';
import 'locale_controller.dart';
import 'seo_meta_stub.dart' if (dart.library.html) 'seo_meta_web.dart' as seo_meta;
import 'web_site_root_stub.dart' if (dart.library.html) 'web_site_root_web.dart' as web_site_root;
import 'company_legal_strip.dart';
import 'site_layout.dart';
import 'solution_screenshot_preview.dart';
import 'solutions_product_showcase.dart';
import 'metallic_site_shell.dart';
import 'site_brand_logo.dart';
import 'contabilidade_funil_page.dart';
import 'funil_apresentacao_app.dart';
import 'funil_escritorio001.dart';
import 'barber_admin_page.dart';
import 'barber_hairdresser_page.dart';
import 'barber_shops_admin_page.dart';
import 'certificado_a1_page.dart';
import 'orcamento_page.dart';
import 'orcamento_registros_page.dart';
import 'site_deferred_pages.dart';
import 'site_surface.dart';
import 'site_hero_wordmark.dart';
import 'site_web_image.dart';
import 'site_fonts.dart';
import 'site_language_menu.dart';
import 'site_public_urls.dart';

/// Loops, parallax e oscilações contínuas — respeita “reduzir movimento” do SO/navegador.
bool allowRichMotion(BuildContext context) {
  if (kIsWeb) return false;
  if (MediaQuery.disableAnimationsOf(context)) return false;
  if (SchedulerBinding.instance.platformDispatcher.accessibilityFeatures.reduceMotion) {
    return false;
  }
  return true;
}

/// Superfícies decorativas estáticas (ex.: gradiente fixo no título) quando animações não foram desligadas pelo ancestral.
bool allowStaticHeroDecor(BuildContext context) => !MediaQuery.disableAnimationsOf(context);

/// Normaliza o path do browser (ex.: `/politica-devolucao.html` → `/politica-devolucao`).
String normalizeWebRoute(String path) {
  if (path.isEmpty) return '/';
  var normalized = path;
  if (normalized.length > 1 && normalized.endsWith('/')) {
    normalized = normalized.substring(0, normalized.length - 1);
  }
  if (normalized.endsWith('.html')) {
    normalized = normalized.substring(0, normalized.length - 5);
  }
  return normalized;
}

void main() {
  configureSiteFonts();
  seo_meta.applySeoMetaTags();
  if (kIsWeb) {
    setUrlStrategy(PathUrlStrategy());
  }
  // Reage a escolha manual de idioma (autodeteccao real e feita no
  // localeResolutionCallback do MaterialApp e propagada via Localizations.localeOf).
  appLocaleController.addListener(() {
    final manual = appLocaleController.value;
    if (manual != null) {
      seo_meta.applyDocumentLanguage(manual.toLanguageTag());
    }
  });
  runApp(const PerfectProSiteApp());
}

class PerfectProSiteApp extends StatefulWidget {
  const PerfectProSiteApp({super.key});

  @override
  State<PerfectProSiteApp> createState() => _PerfectProSiteAppState();
}

class _PerfectProSiteAppState extends State<PerfectProSiteApp> {
  ThemeMode _themeMode = ThemeMode.light;

  void _toggleTheme() {
    setState(() {
      _themeMode = _themeMode == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark;
    });
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<Locale?>(
      valueListenable: appLocaleController,
      builder: (context, manualLocale, _) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: kCompanyFantasyName,
          theme: buildPerfectProLightTheme(),
          darkTheme: buildPerfectProDarkTheme(),
          themeMode: _themeMode,
          builder: (context, child) {
            final media = MediaQuery.of(context);
            return MediaQuery(
              data: media.copyWith(
                textScaler: TextScaler.linear(media.textScaler.scale(1) * 1.15),
              ),
              child: child ?? const SizedBox.shrink(),
            );
          },
          locale: manualLocale,
          supportedLocales: kSupportedLocales,
          localizationsDelegates: const <LocalizationsDelegate<Object>>[
            AppLocalizations.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          localeResolutionCallback: (deviceLocale, supportedLocales) {
            final resolved = resolveSupportedLocale(deviceLocale, supportedLocales);
            seo_meta.applyDocumentLanguage(resolved.toLanguageTag());
            return resolved;
          },
          onGenerateInitialRoutes: (String initialRouteName) {
            return [_buildMaterialRoute(RouteSettings(name: initialRouteName))];
          },
          onGenerateRoute: (RouteSettings settings) {
            return _buildMaterialRoute(settings);
          },
        );
      },
    );
  }

  MaterialPageRoute<void> _buildMaterialRoute(RouteSettings settings) {
    final routeName = normalizeWebRoute(settings.name ?? '/');

    final barberShopId =
        parseBarberShopIdFromRoute(routeName, kBarberHairdresserPath);
    if (barberShopId != null &&
        routeName != kBarberHairdresserPath &&
        routeName.startsWith('$kBarberHairdresserPath/')) {
      return MaterialPageRoute<void>(
        settings: settings,
        builder: (_) => BarberHairdresserPage(shopId: barberShopId),
      );
    }
    final barberAdminShopId =
        parseBarberShopIdFromRoute(routeName, kBarberAdminPath);
    if (barberAdminShopId != null &&
        routeName != kBarberAdminPath &&
        routeName.startsWith('$kBarberAdminPath/')) {
      return MaterialPageRoute<void>(
        settings: settings,
        builder: (_) => BarberAdminPage(shopId: barberAdminShopId),
      );
    }

    switch (routeName) {
      case '/politica-devolucao':
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => buildPoliticaDevolucaoPage(),
        );
      case '/politica-privacidade-site':
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => buildPoliticaPrivacidadeSitePage(onToggleTheme: _toggleTheme),
        );
      case '/pre-cadastro':
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => buildPreCadastroPage(onToggleTheme: _toggleTheme),
        );
      case '/politica-privacidade-clinica-iii':
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => buildClinicaIiiPrivacyPage(),
        );
      case '/termos-clinica-iii':
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => buildClinicaIiiTermsPage(),
        );
      case '/dados-saude-lgpd-clinica-iii':
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => buildClinicaIiiHealthLgpdPage(),
        );
      case '/perfectgest-i-politica-privacidade':
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => buildPerfectGestIPrivacyPage(),
        );
      case '/perfectgest-i-termos':
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => buildPerfectGestITermsPage(),
        );
      case '/perfectgest-i-exclusao-dados':
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => buildPerfectGestIDeletionPage(),
        );
      case '/perfectgest-i-faq':
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => buildPerfectGestIFaqPage(),
        );
      case '/faq-contabilgest':
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => buildContabilgestFaqPage(onToggleTheme: _toggleTheme),
        );
      case '/contabilidade':
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => const ContabilidadeFunilPage(perfil: kFunilPerfectGestApresentacao),
        );
      case kContabilidadeEscritorio001Path:
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => const ContabilidadeFunilEscritorio001Page(),
        );
      case '/A1_Certificado':
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => const CertificadoA1Page(),
        );
      case kBarberHairdresserPath:
        // Legado: /Barber_Hairdresser → shop piloto (compat QR/PWA).
        return MaterialPageRoute<void>(
          settings: RouteSettings(
            name: '$kBarberHairdresserPath/$kBarberDefaultShopId',
            arguments: settings.arguments,
          ),
          builder: (_) =>
              const BarberHairdresserPage(shopId: kBarberDefaultShopId),
        );
      case kBarberAdminPath:
        return MaterialPageRoute<void>(
          settings: RouteSettings(
            name: '$kBarberAdminPath/$kBarberDefaultShopId',
            arguments: settings.arguments,
          ),
          builder: (_) => const BarberAdminPage(shopId: kBarberDefaultShopId),
        );
      case kBarberShopsAdminPath:
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => const BarberShopsAdminPage(),
        );
      case kOrcamentoPath:
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => const OrcamentoPage(),
        );
      case kOrcamentoRegistrosPath:
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => const OrcamentoRegistrosPage(),
        );
      case '/amostra-metal':
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => buildMetallicPreviewPage(),
        );
      case '/':
      default:
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => SiteHomePage(onToggleTheme: _toggleTheme),
        );
    }
  }
}

class SiteHomePage extends StatefulWidget {
  const SiteHomePage({super.key, required this.onToggleTheme});
  final VoidCallback onToggleTheme;

  @override
  State<SiteHomePage> createState() => _SiteHomePageState();
}

class _SiteHomePageState extends State<SiteHomePage> {
  final ScrollController _scrollController = ScrollController();
  final ValueNotifier<double> _scrollPixels = ValueNotifier<double>(0);
  final GlobalKey _homeKey = GlobalKey();
  final GlobalKey _solutionsKey = GlobalKey();
  final GlobalKey _portfolioKey = GlobalKey();
  final GlobalKey _contactKey = GlobalKey();
  static const double _headerHeight = 76;
  int _mobileNavIndex = 0;
  static const int _heavySectionCount = 4;
  int _heavyRevealStage = 0;

  @override
  void initState() {
    super.initState();
    seo_meta.applyHomePageSeoMetaTags();
    _scrollController.addListener(_onScroll);
    if (!kIsWeb) {
      _heavyRevealStage = _heavySectionCount;
    } else {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        Future<void>.delayed(const Duration(milliseconds: 900), _startStaggeredReveal);
      });
    }
  }

  void _startStaggeredReveal() {
    if (!mounted || _heavyRevealStage >= _heavySectionCount) return;
    _revealNextHeavySection();
  }

  void _revealNextHeavySection() {
    if (!mounted || _heavyRevealStage >= _heavySectionCount) return;
    setState(() => _heavyRevealStage++);
    if (_heavyRevealStage < _heavySectionCount) {
      Future<void>.delayed(const Duration(milliseconds: 350), _revealNextHeavySection);
    }
  }

  void _enableAllHeavySections() {
    if (_heavyRevealStage >= _heavySectionCount || !mounted) return;
    setState(() => _heavyRevealStage = _heavySectionCount);
  }

  void _onScroll() {
    if (!_scrollController.hasClients) return;
    _scrollPixels.value = _scrollController.offset;
    if (_scrollController.offset > 48) {
      _enableAllHeavySections();
    }
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    _scrollPixels.dispose();
    super.dispose();
  }

  void _scrollTo(GlobalKey key) {
    _enableAllHeavySections();
    final ctx = key.currentContext;
    if (ctx == null) return;
    final box = ctx.findRenderObject() as RenderBox?;
    if (box == null) return;
    final offset = box.localToGlobal(Offset.zero).dy + _scrollController.offset - _headerHeight - 12;
    _scrollController.animateTo(
      offset.clamp(0, _scrollController.position.maxScrollExtent),
      duration: const Duration(milliseconds: 520),
      curve: Curves.easeInOutCubic,
    );
  }

  void _onMobileNavTap(int index) {
    switch (index) {
      case 0:
        _scrollTo(_homeKey);
      case 1:
        _scrollTo(_solutionsKey);
      case 2:
        _scrollTo(_portfolioKey);
      case 3:
        Navigator.of(context).push<void>(
          MaterialPageRoute<void>(builder: (_) => SobreNosPage(onToggleTheme: widget.onToggleTheme)),
        );
        return;
      case 4:
        _scrollTo(_contactKey);
    }
    setState(() => _mobileNavIndex = index);
  }

  Widget _buildHeavySection({
    required int stageIndex,
    required Key sectionKey,
    required String title,
    required double skeletonHeight,
    required Widget child,
  }) {
    if (_heavyRevealStage > stageIndex) {
      return child;
    }
    return _DeferredSectionSkeleton(
      key: sectionKey,
      title: title,
      estimatedHeight: skeletonHeight,
    );
  }

  @override
  Widget build(BuildContext context) {
    final isMobileNav = MediaQuery.sizeOf(context).width < 980;
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      backgroundColor: siteScaffoldBackground(context),
      bottomNavigationBar: isMobileNav
          ? NavigationBar(
              selectedIndex: _mobileNavIndex,
              height: 68,
              onDestinationSelected: _onMobileNavTap,
              destinations: [
                NavigationDestination(
                  icon: const Icon(Icons.home_outlined),
                  selectedIcon: const Icon(Icons.home),
                  label: l10n.navHome,
                ),
                NavigationDestination(
                  icon: const Icon(Icons.widgets_outlined),
                  selectedIcon: const Icon(Icons.widgets_rounded),
                  label: l10n.navSolutionsShort,
                ),
                NavigationDestination(
                  icon: const Icon(Icons.work_outline_rounded),
                  selectedIcon: const Icon(Icons.work_rounded),
                  label: l10n.navPortfolio,
                ),
                NavigationDestination(
                  icon: const Icon(Icons.info_outline_rounded),
                  selectedIcon: const Icon(Icons.info_rounded),
                  label: l10n.navAboutShort,
                ),
                NavigationDestination(
                  icon: const Icon(Icons.mail_outline_rounded),
                  selectedIcon: const Icon(Icons.mail_rounded),
                  label: l10n.navContact,
                ),
              ],
            )
          : null,
      body: Stack(
        clipBehavior: Clip.none,
        children: [
          const SiteShieldBackground(),
          SingleChildScrollView(
            controller: _scrollController,
            child: Semantics(
              container: true,
              explicitChildNodes: true,
              label: l10n.siteMainLandmarkSemantics,
              child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: _headerHeight + 12),
                HeroSection(key: _homeKey, scrollListenable: _scrollPixels),
                _buildHeavySection(
                  stageIndex: 0,
                  sectionKey: _solutionsKey,
                  title: l10n.navSolutions,
                  skeletonHeight: 620,
                  child: SectionCard(
                    key: _solutionsKey,
                    title: l10n.navSolutions,
                    child: AnimatedSolutionsSectionContent(scrollListenable: _scrollPixels),
                  ),
                ),
                _buildHeavySection(
                  stageIndex: 1,
                  sectionKey: _portfolioKey,
                  title: l10n.navPortfolio,
                  skeletonHeight: 340,
                  child: SectionCard(
                    key: _portfolioKey,
                    title: l10n.navPortfolio,
                    child: const PortfolioMotionBlock(),
                  ),
                ),
                _buildHeavySection(
                  stageIndex: 2,
                  sectionKey: _contactKey,
                  title: l10n.navContact,
                  skeletonHeight: 320,
                  child: SectionCard(
                    key: _contactKey,
                    title: l10n.navContact,
                    child: const ContactMotionBlock(),
                  ),
                ),
                _buildHeavySection(
                  stageIndex: 3,
                  sectionKey: const ValueKey('footer'),
                  title: l10n.footerComplianceTitle,
                  skeletonHeight: 250,
                  child: _HomeComplianceFooter(onToggleTheme: widget.onToggleTheme),
                ),
                SizedBox(height: kIsWeb ? 100 : 24),
              ],
            ),
            ),
          ),
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: SiteHeader(
              height: _headerHeight,
              onToggleTheme: widget.onToggleTheme,
              onHome: () => _scrollTo(_homeKey),
              onSolutions: () => _scrollTo(_solutionsKey),
              onPortfolio: () => _scrollTo(_portfolioKey),
              onAbout: () => Navigator.of(context).push<void>(
                    MaterialPageRoute<void>(builder: (_) => SobreNosPage(onToggleTheme: widget.onToggleTheme)),
                  ),
              onPreCadastro: () => openPreCadastroPage(
                    context,
                    onToggleTheme: widget.onToggleTheme,
                  ),
              onContact: () => _scrollTo(_contactKey),
            ),
          ),
          if (kIsWeb)
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              child: _WebCookieConsentBanner(onToggleTheme: widget.onToggleTheme),
            ),
        ],
      ),
    );
  }
}

/// Página institucional: layout legível, blocos semânticos e SEO web (meta + título) via [seo_meta].
class SobreNosPage extends StatefulWidget {
  const SobreNosPage({super.key, this.onToggleTheme});

  final VoidCallback? onToggleTheme;

  @override
  State<SobreNosPage> createState() => _SobreNosPageState();
}

class _SobreNosPageState extends State<SobreNosPage> {
  @override
  void initState() {
    super.initState();
    seo_meta.applyAboutPageSeoMetaTags();
  }

  @override
  void dispose() {
    seo_meta.restoreGlobalSeoMetaTags();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final l10n = AppLocalizations.of(context);
    return Semantics(
      label: l10n.aboutPageSemantics,
      child: Scaffold(
        backgroundColor: siteScaffoldBackground(context),
        appBar: AppBar(
          backgroundColor: siteAppBarBackground(context),
          surfaceTintColor: Colors.transparent,
          leading: IconButton(
            icon: Icon(Icons.arrow_back, color: cs.primary),
            tooltip: l10n.aboutBackTooltip,
            onPressed: () => Navigator.of(context).pop(),
          ),
          title: Row(
            children: [
              const SiteBrandLogo(height: 32, width: 32),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  l10n.navAbout,
                  style: GoogleFonts.inter(fontWeight: FontWeight.w700, color: cs.onSurface),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
          actions: [
            IconButton(
              tooltip: l10n.tooltipWhatsApp,
              onPressed: _openWhatsApp,
              icon: Icon(Icons.chat_rounded, color: cs.primary, size: 22),
            ),
            IconButton(
              tooltip: l10n.tooltipSacEmail,
              onPressed: _openSacEmail,
              icon: Icon(Icons.mail_outline_rounded, color: cs.primary),
            ),
            if (widget.onToggleTheme != null)
              IconButton(
                tooltip: Theme.of(context).brightness == Brightness.dark ? l10n.themeLight : l10n.themeDark,
                onPressed: widget.onToggleTheme,
                icon: Icon(
                  Theme.of(context).brightness == Brightness.dark ? Icons.light_mode_rounded : Icons.dark_mode_rounded,
                  color: cs.primary,
                ),
              ),
          ],
        ),
        body: SiteBackgroundShell(
          child: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(
                  kSiteHorizontalPadding,
                  16,
                  kSiteHorizontalPadding,
                  28,
                ),
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: kSiteContentMaxWidth),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Semantics(
                          header: true,
                          child: Text(
                            kCompanyFantasyName,
                            style: GoogleFonts.inter(
                              fontSize: 13,
                              letterSpacing: 0.6,
                              fontWeight: FontWeight.w600,
                              color: cs.primary,
                            ),
                          ),
                        ),
                        const SizedBox(height: 6),
                        Semantics(
                          header: true,
                          child: Text(
                            l10n.navAbout,
                            style: GoogleFonts.inter(
                              fontSize: 28,
                              fontWeight: FontWeight.w800,
                              height: 1.15,
                              color: cs.onSurface,
                            ),
                          ),
                        ),
                        const SizedBox(height: 10),
                        Text(
                          l10n.aboutHeroSubtitle,
                          style: GoogleFonts.inter(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            color: cs.onSurface.withValues(alpha: 0.72),
                            height: 1.35,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          l10n.aboutHeroIntro,
                          style: GoogleFonts.inter(
                            fontSize: 15,
                            color: cs.onSurface.withValues(alpha: 0.78),
                            height: 1.5,
                          ),
                        ),
                        const SizedBox(height: 22),
                        Divider(height: 1, color: cs.outline.withValues(alpha: 0.35)),
                        const SizedBox(height: 22),
                        _SobreNosSection(
                          icon: Icons.flag_rounded,
                          title: l10n.aboutCompanyTitle,
                          body: l10n.aboutCompanyBody,
                        ),
                        const SizedBox(height: 18),
                        _SobreNosSection(
                          icon: Icons.smartphone_rounded,
                          title: l10n.aboutAppsTitle,
                          body: l10n.aboutAppsBody,
                        ),
                        const SizedBox(height: 18),
                        _SobreNosSection(
                          icon: Icons.language_rounded,
                          title: l10n.aboutWebTitle,
                          body: l10n.aboutWebBody,
                        ),
                        const SizedBox(height: 18),
                        _SobreNosSection(
                          icon: Icons.laptop_windows_rounded,
                          title: l10n.aboutDesktopTitle,
                          body: l10n.aboutDesktopBody,
                        ),
                        const SizedBox(height: 18),
                        _SobreNosSection(
                          icon: Icons.verified_rounded,
                          title: l10n.aboutWhyTitle,
                          body: l10n.aboutWhyBody,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
              const _SobreNosLegalFooter(),
            ],
          ),
        ),
      ),
    );
  }
}

class _SobreNosSection extends StatelessWidget {
  const _SobreNosSection({required this.icon, required this.title, required this.body});

  final IconData icon;
  final String title;
  final String body;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      container: true,
      label: title,
      child: SiteSectionPanel(
        radius: 16,
        padding: const EdgeInsets.fromLTRB(18, 18, 18, 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(icon, color: Theme.of(context).colorScheme.primary, size: 24),
                const SizedBox(width: 12),
                Expanded(child: siteSectionTitle(context, title, fontSize: 17)),
              ],
            ),
            const SizedBox(height: 12),
            Text(body, style: siteBodyTextStyle(context, height: 1.55)),
          ],
        ),
      ),
    );
  }
}

class _SobreNosLegalFooter extends StatelessWidget {
  const _SobreNosLegalFooter();

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final year = DateTime.now().year;
    final l10n = AppLocalizations.of(context);
    return Semantics(
      label: l10n.aboutFooterSemantics,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: cs.surfaceContainerHighest.withValues(alpha: 0.92),
          border: Border(top: BorderSide(color: cs.outline.withValues(alpha: 0.35))),
        ),
        child: SafeArea(
          top: false,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(
              kSiteHorizontalPadding,
              8,
              kSiteHorizontalPadding,
              10,
            ),
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: kSiteContentMaxWidth),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const CompanyLegalStrip(dense: true),
                    const SizedBox(height: 6),
                    Text(
                      l10n.aboutFooterOffer,
                      style: GoogleFonts.inter(
                        fontSize: 11,
                        height: 1.35,
                        color: cs.onSurface.withValues(alpha: 0.82),
                      ),
                    ),
                    Align(
                      alignment: Alignment.centerLeft,
                      child: TextButton(
                        onPressed: () => launchUrl(
                          Uri.parse(kPerfectGestContabilIProductUrl),
                          mode: LaunchMode.externalApplication,
                          webOnlyWindowName: kIsWeb ? '_blank' : null,
                        ),
                        style: TextButton.styleFrom(
                          padding: const EdgeInsets.symmetric(horizontal: 0, vertical: 4),
                          visualDensity: VisualDensity.compact,
                          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                        ),
                        child: Text(
                          l10n.aboutFooterDownload,
                          style: GoogleFonts.inter(
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      l10n.aboutFooterCopyright(year),
                      style: GoogleFonts.inter(
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        height: 1.3,
                        color: cs.onSurface.withValues(alpha: 0.82),
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      l10n.aboutFooterDisclaimer,
                      style: GoogleFonts.inter(
                        fontSize: 10,
                        height: 1.35,
                        color: cs.onSurface.withValues(alpha: 0.58),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

Widget _footerActionLink(String label, VoidCallback onPressed, {required double fontSize}) {
  return TextButton(
    style: TextButton.styleFrom(
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
      alignment: Alignment.center,
      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
    ),
    onPressed: onPressed,
    child: Text(label, style: GoogleFonts.inter(fontSize: fontSize), textAlign: TextAlign.center),
  );
}

class SolucoesNuvemPage extends StatelessWidget {
  const SolucoesNuvemPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      backgroundColor: siteScaffoldBackground(context),
      appBar: AppBar(
        title: Text(l10n.cloudPageTitle),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: SiteBackgroundShell(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 28),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _CloudHeader(title: l10n.cloudHeaderTitle),
            const SizedBox(height: 14),
            _CloudItem(title: l10n.cloudManagedTitle, body: l10n.cloudManagedBody),
            _CloudItem(title: l10n.cloudScaleTitle, body: l10n.cloudScaleBody),
            _CloudItem(title: l10n.cloudDataTitle, body: l10n.cloudDataBody),
            _CloudItem(title: l10n.cloudBigDataTitle, body: l10n.cloudBigDataBody),
            _CloudItem(title: l10n.cloudSqlTitle, body: l10n.cloudSqlBody),
              _CloudItem(title: l10n.cloudFirebaseTitle, body: l10n.cloudFirebaseBody),
            ],
          ),
        ),
      ),
    );
  }
}

class _CloudHeader extends StatelessWidget {
  const _CloudHeader({required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: cs.surfaceContainerHighest.withValues(alpha: 0.55),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: cs.outline),
      ),
      child: Text(
        title,
        style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w800, height: 1.15),
      ),
    );
  }
}

class _CloudItem extends StatelessWidget {
  const _CloudItem({required this.title, required this.body});

  final String title;
  final String body;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: cs.surfaceContainerHighest.withValues(alpha: 0.40),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: cs.outline.withValues(alpha: 0.7)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: const TextStyle(fontSize: 15.5, fontWeight: FontWeight.w700)),
            const SizedBox(height: 6),
            Text(body, style: TextStyle(fontSize: 13.3, color: cs.onSurface.withValues(alpha: 0.82), height: 1.35)),
          ],
        ),
      ),
    );
  }
}

/// Rodapé da home: ética, privacidade do site e cookies — sem marcas de terceiros.
class _HomeComplianceFooter extends StatelessWidget {
  const _HomeComplianceFooter({required this.onToggleTheme});

  final VoidCallback onToggleTheme;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final l10n = AppLocalizations.of(context);
        final w = constraints.hasBoundedWidth && constraints.maxWidth.isFinite
            ? constraints.maxWidth
            : MediaQuery.sizeOf(context).width;
        final padH = w < 400 ? 12.0 : kSiteHorizontalPadding;
        final innerPad = w < 400 ? 14.0 : 18.0;
        final stackLinks = w < 440;
        return Semantics(
          label: l10n.footerSemantics,
          child: Padding(
            padding: EdgeInsets.fromLTRB(padH, 10, padH, 12),
            child: SiteSectionPanel(
              radius: 16,
              padding: EdgeInsets.fromLTRB(innerPad, 14, innerPad, 14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const CompanyLegalStrip(dense: true),
                  Padding(
                    padding: EdgeInsets.symmetric(vertical: w < 360 ? 8 : 10),
                    child: Divider(
                      height: 1,
                      color: Theme.of(context).colorScheme.outline.withValues(alpha: 0.35),
                    ),
                  ),
                  siteSectionTitle(
                    context,
                    l10n.footerComplianceTitle,
                    fontSize: w < 360 ? 15 : 16,
                  ),
                  SizedBox(height: w < 360 ? 6 : 8),
                  Text(
                    l10n.footerComplianceBody,
                    style: siteBodyTextStyle(context, fontSize: w < 360 ? 12 : 12.5, height: 1.5),
                    textAlign: w < 480 ? TextAlign.center : TextAlign.start,
                  ),
                        SizedBox(height: w < 360 ? 10 : 12),
                        if (stackLinks)
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              _footerActionLink(
                                l10n.footerLinkPrivacyPolicy,
                                () => openPoliticaPrivacidadePage(context, onToggleTheme: onToggleTheme),
                                fontSize: w < 360 ? 12 : 12.5,
                              ),
                              const SizedBox(height: 4),
                              _footerActionLink(
                                l10n.footerLinkManageCookies,
                                () => openPoliticaPrivacidadePage(context, onToggleTheme: onToggleTheme),
                                fontSize: w < 360 ? 12 : 12.5,
                              ),
                              const SizedBox(height: 4),
                              _footerActionLink(
                                l10n.footerLinkEthicsCompliance,
                                () => openPoliticaDevolucaoPage(context),
                                fontSize: w < 360 ? 12 : 12.5,
                              ),
                            ],
                          )
                        else
                          Wrap(
                            alignment: w < 520 ? WrapAlignment.center : WrapAlignment.start,
                            spacing: 4,
                            runSpacing: 6,
                            children: [
                              TextButton(
                                onPressed: () => openPoliticaPrivacidadePage(
                                  context,
                                  onToggleTheme: onToggleTheme,
                                ),
                                child: Text(l10n.footerLinkPrivacyPolicy, style: GoogleFonts.inter(fontSize: 12.5)),
                              ),
                              TextButton(
                                onPressed: () => openPoliticaPrivacidadePage(
                                  context,
                                  onToggleTheme: onToggleTheme,
                                ),
                                child: Text(l10n.footerLinkManageCookies, style: GoogleFonts.inter(fontSize: 12.5)),
                              ),
                              TextButton(
                                onPressed: () => openPoliticaDevolucaoPage(context),
                                child: Text(l10n.footerLinkEthicsCompliance, style: GoogleFonts.inter(fontSize: 12.5)),
                              ),
                            ],
                          ),
                  ],
                ),
              ),
            ),
        );
      },
    );
  }
}

/// Barra inferior (só web): Consent Mode alinhado ao `index.html`, sem alterar hero nem secções.
class _WebCookieConsentBanner extends StatefulWidget {
  const _WebCookieConsentBanner({required this.onToggleTheme});

  final VoidCallback onToggleTheme;

  @override
  State<_WebCookieConsentBanner> createState() => _WebCookieConsentBannerState();
}

class _WebCookieConsentBannerState extends State<_WebCookieConsentBanner> {
  late bool _visible;

  @override
  void initState() {
    super.initState();
    _visible = kIsWeb && !cookie_consent.isCookieChoiceStored();
  }

  void _snackReload(BuildContext context) {
    if (!mounted) return;
    final l10n = AppLocalizations.of(context);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(l10n.cookieSnackReload),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (!_visible) return const SizedBox.shrink();
    final cs = Theme.of(context).colorScheme;
    final w = MediaQuery.sizeOf(context).width;
    final narrow = w < 520;
    final l10n = AppLocalizations.of(context);
    return Material(
      elevation: 12,
      color: cs.surface.withValues(alpha: 0.97),
      shadowColor: Colors.black45,
      child: SafeArea(
        top: false,
        child: DecoratedBox(
          decoration: BoxDecoration(
            border: Border(top: BorderSide(color: cs.primary.withValues(alpha: 0.45), width: 1)),
          ),
          child: Padding(
            padding: EdgeInsets.fromLTRB(narrow ? 12 : 16, 10, narrow ? 12 : 16, 10),
            child: narrow
                ? Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text(
                        l10n.cookieBannerNarrow,
                        style: GoogleFonts.inter(fontSize: 12.5, height: 1.35, color: cs.onSurface.withValues(alpha: 0.88)),
                      ),
                      const SizedBox(height: 10),
                      _cookieActions(context, cs, l10n, narrow: true),
                    ],
                  )
                : Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Expanded(
                        child: Text(
                          l10n.cookieBannerWide,
                          style: GoogleFonts.inter(fontSize: 13, height: 1.35, color: cs.onSurface.withValues(alpha: 0.88)),
                        ),
                      ),
                      const SizedBox(width: 12),
                      _cookieActions(context, cs, l10n, narrow: false),
                    ],
                  ),
          ),
        ),
      ),
    );
  }

  Widget _cookieActions(BuildContext context, ColorScheme cs, AppLocalizations l10n, {required bool narrow}) {
    Widget row = Wrap(
      spacing: 6,
      runSpacing: 6,
      alignment: narrow ? WrapAlignment.start : WrapAlignment.end,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        TextButton(
          onPressed: () => openPoliticaPrivacidadePage(
            context,
            onToggleTheme: widget.onToggleTheme,
          ),
          child: Text(l10n.cookieBtnPolicy, style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w600)),
        ),
        TextButton(
          onPressed: () {
            cookie_consent.denyAnalyticsMeasurementConsent();
            setState(() => _visible = false);
            _snackReload(context);
          },
          child: Text(l10n.cookieBtnDeny, style: GoogleFonts.inter(fontSize: 13)),
        ),
        FilledButton(
          onPressed: () {
            cookie_consent.grantAnalyticsMeasurementConsent();
            setState(() => _visible = false);
          },
          child: Text(l10n.cookieBtnAccept, style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w600)),
        ),
      ],
    );
    return row;
  }
}

Future<void> _openWhatsApp({String? prefilledBody}) async {
  final uri = prefilledBody == null || prefilledBody.isEmpty
      ? Uri.parse('https://wa.me/$kWhatsAppDigits')
      : Uri.parse('https://wa.me/$kWhatsAppDigits').replace(
          queryParameters: <String, String>{'text': prefilledBody},
        );
  await launchUrl(
    uri,
    mode: LaunchMode.externalApplication,
    webOnlyWindowName: kIsWeb ? '_blank' : null,
  );
}

Future<void> _openSacEmail() async {
  if (kIsWeb) {
    final gmailCompose = Uri.https('mail.google.com', '/mail/', <String, String>{
      'view': 'cm',
      'fs': '1',
      'to': kEmailSac,
      'su': 'Contato Perfect Gest Dev',
    });
    await launchUrl(
      gmailCompose,
      mode: LaunchMode.externalApplication,
      webOnlyWindowName: '_blank',
    );
    return;
  }
  final uri = Uri(
    scheme: 'mailto',
    path: kEmailSac,
    queryParameters: const {'subject': 'Contato Perfect Gest Dev'},
  );
  await launchUrl(uri, mode: LaunchMode.platformDefault);
}

Future<void> _openSiteUrl() async {
  if (kIsWeb) {
    web_site_root.navigateToSameOriginRoot();
    return;
  }
  final uri = Uri.parse('$kSitePublicOrigin/');
  await launchUrl(uri, mode: LaunchMode.platformDefault);
}

class SiteHeader extends StatelessWidget {
  const SiteHeader({
    super.key,
    required this.height,
    required this.onToggleTheme,
    required this.onHome,
    required this.onSolutions,
    required this.onPortfolio,
    required this.onAbout,
    required this.onPreCadastro,
    required this.onContact,
  });

  final double height;
  final VoidCallback onToggleTheme;
  final VoidCallback onHome;
  final VoidCallback onSolutions;
  final VoidCallback onPortfolio;
  final VoidCallback onAbout;
  final VoidCallback onPreCadastro;
  final VoidCallback onContact;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final isCompact = MediaQuery.sizeOf(context).width < 980;
    final l10n = AppLocalizations.of(context);
    return Semantics(
      header: true,
      label: l10n.siteHeaderLandmarkSemantics,
      child: Container(
        height: height,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        decoration: BoxDecoration(
          color: siteHeaderBackground(context),
          border: Border(bottom: BorderSide(color: siteHeaderBorderColor(context))),
        ),
        child: Row(
          children: [
            Semantics(
              button: true,
              label: l10n.navHome,
              child: InkWell(
                onTap: onHome,
                borderRadius: BorderRadius.circular(8),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 6),
                  child: SiteBrandLogo(height: 52, width: 46),
                ),
              ),
            ),
            const SizedBox(width: 8),
            if (isCompact) const Spacer(),
            if (!isCompact)
              IconButton(
                tooltip: l10n.tooltipWhatsApp,
                onPressed: _openWhatsApp,
                icon: Icon(Icons.chat_rounded, color: cs.primary, size: 22),
              ),
            if (!isCompact)
              IconButton(
                tooltip: l10n.tooltipSacEmail,
                onPressed: _openSacEmail,
                icon: Icon(Icons.mail_outline_rounded, color: cs.primary, size: 22),
              ),
            if (!isCompact)
              IconButton(
                tooltip: isDark ? l10n.themeLight : l10n.themeDark,
                onPressed: onToggleTheme,
                icon: Icon(isDark ? Icons.light_mode_rounded : Icons.dark_mode_rounded, color: cs.primary, size: 22),
              ),
            if (!isCompact) const SiteLanguageMenuButton(),
            if (!isCompact) const Spacer(),
            if (isCompact)
              Flexible(
                fit: FlexFit.loose,
                child: Align(
                  alignment: Alignment.centerRight,
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          tooltip: l10n.tooltipWhatsApp,
                          onPressed: _openWhatsApp,
                          icon: Icon(Icons.chat_rounded, color: cs.primary, size: 22),
                        ),
                        IconButton(
                          tooltip: l10n.tooltipSacEmail,
                          onPressed: _openSacEmail,
                          icon: Icon(Icons.mail_outline_rounded, color: cs.primary, size: 22),
                        ),
                        IconButton(
                          tooltip: isDark ? l10n.themeLight : l10n.themeDark,
                          onPressed: onToggleTheme,
                          icon: Icon(
                            isDark ? Icons.light_mode_rounded : Icons.dark_mode_rounded,
                            color: cs.primary,
                            size: 22,
                          ),
                        ),
                        const SiteLanguageMenuButton(),
                        PopupMenuButton<String>(
                          tooltip: l10n.menuOpen,
                          icon: Icon(Icons.menu_rounded, color: cs.primary, size: 22),
                          onSelected: (value) {
                            switch (value) {
                              case 'home':
                                onHome();
                              case 'solutions':
                                onSolutions();
                              case 'portfolio':
                                onPortfolio();
                              case 'about':
                                onAbout();
                              case 'precadastro':
                                onPreCadastro();
                              case 'contact':
                                onContact();
                            }
                          },
                          itemBuilder: (context) => <PopupMenuEntry<String>>[
                            PopupMenuItem(value: 'home', child: Text(l10n.navHome)),
                            PopupMenuItem(value: 'solutions', child: Text(l10n.navSolutions)),
                            PopupMenuItem(value: 'portfolio', child: Text(l10n.navPortfolio)),
                            PopupMenuItem(value: 'about', child: Text(l10n.navAbout)),
                            PopupMenuItem(value: 'precadastro', child: Text(l10n.navPreCadastro)),
                            PopupMenuItem(value: 'contact', child: Text(l10n.navContact)),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              )
            else
              Flexible(
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      _HeaderBtn(label: l10n.navHome, onTap: onHome),
                      _HeaderBtn(label: l10n.navSolutions, onTap: onSolutions),
                      _HeaderBtn(label: l10n.navPortfolio, onTap: onPortfolio),
                      _HeaderBtn(label: l10n.navAbout, onTap: onAbout),
                      _HeaderBtn(label: l10n.navPreCadastro, onTap: onPreCadastro),
                      _HeaderBtn(label: l10n.navContact, onTap: onContact),
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _HeaderBtn extends StatelessWidget {
  const _HeaderBtn({required this.label, required this.onTap});
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 6),
      child: TextButton(
        onPressed: onTap,
        child: Text(
          label,
          style: GoogleFonts.inter(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: siteHeaderNavLabelColor(context),
          ),
        ),
      ),
    );
  }
}

class HeroSection extends StatefulWidget {
  const HeroSection({super.key, required this.scrollListenable});
  final ValueListenable<double> scrollListenable;

  @override
  State<HeroSection> createState() => _HeroSectionState();
}

class _HeroSectionState extends State<HeroSection> with SingleTickerProviderStateMixin {
  late final AnimationController _ambient = AnimationController(vsync: this, duration: const Duration(seconds: 4));

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      if (allowStaticHeroDecor(context)) {
        _ambient.repeat();
      } else {
        _ambient.value = 0;
      }
    });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (kIsWeb) {
      precacheImage(
        NetworkImage(siteWebRootUrl(kSiteHeroWordmarkWebPath)),
        context,
      );
    } else {
      precacheImage(const AssetImage(kSiteHeroWordmarkAsset), context);
    }
  }

  @override
  void dispose() {
    _ambient.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final motion = allowRichMotion(context);
    final staticDecor = allowStaticHeroDecor(context);
    final accentMotion = staticDecor;
    final cs = Theme.of(context).colorScheme;
    final l10n = AppLocalizations.of(context);
    return Semantics(
      label: l10n.heroSemanticsLabel,
      child: ValueListenableBuilder<double>(
        valueListenable: widget.scrollListenable,
        builder: (context, scroll, _) {
          final parallaxY = motion ? -scroll * 0.07 : 0.0;
          return Transform.translate(
            offset: Offset(0, parallaxY),
            child: Padding(
              padding: const EdgeInsets.fromLTRB(24, 20, 24, 18),
              child: AnimatedBuilder(
                animation: _ambient,
                builder: (context, _) {
                  final screenWidth = MediaQuery.sizeOf(context).width;
                  final isCompactHero = screenWidth < 760;
                  final heroSubtitleSize = isCompactHero ? 15.0 : 18.0;
                  final heroQualitySize = isCompactHero ? 24.0 : 32.0;
                  final pulse = accentMotion ? (0.45 + 0.55 * (0.5 + 0.5 * math.sin(_ambient.value * math.pi * 2))) : 0.55;
                  final beat = accentMotion ? (0.5 + 0.5 * math.sin(_ambient.value * math.pi * 6)) : 0.5;
                  final borderColor = Color.lerp(cs.outline, cs.primary, pulse * 0.55)!;
                  final titleGold = Theme.of(context).brightness == Brightness.dark
                      ? BrandPalette.goldWarm
                      : BrandPalette.goldReadableLight;
                  return SiteRaisedBlock(
                    lift: 1.0 + (beat * 0.12),
                    goldIntensity: 0.88 + (beat * 0.22),
                    borderColor: borderColor,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Semantics(
                          header: true,
                          image: true,
                          label: l10n.heroBrandLinkSemantics,
                          child: MouseRegion(
                            cursor: SystemMouseCursors.click,
                            child: SiteHeroWordmark(onTap: _openSiteUrl),
                          ),
                        ),
                        const SizedBox(height: 18),
                        _HeroContabilIntro(l10n: l10n, colorScheme: cs),
                        const SizedBox(height: 22),
                        Divider(
                          height: 1,
                          thickness: 1,
                          color: BrandPalette.goldWarm.withValues(alpha: 0.55),
                        ),
                        const SizedBox(height: 18),
                        Semantics(
                          header: true,
                          label: l10n.heroAppsQualityTitle,
                          child: siteMetallicGoldText(
                            context,
                            l10n.heroAppsQualityTitle,
                            fontSize: heroQualitySize,
                            fontWeight: FontWeight.w800,
                            height: 1.15,
                            fallbackColor: titleGold,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Semantics(
                          header: true,
                          label: l10n.heroHeadline1,
                          child: siteMetallicGoldText(
                            context,
                            l10n.heroHeadline1,
                            fontSize: heroSubtitleSize,
                            fontWeight: FontWeight.w800,
                            height: 1.15,
                            fallbackColor: titleGold,
                          ),
                        ),
                        const SizedBox(height: 10),
                        siteMetallicGoldText(
                          context,
                          l10n.heroHeadline2,
                          fontSize: heroSubtitleSize,
                          height: 1.45,
                          compact: true,
                          fallbackColor: titleGold,
                        ),
                        const SizedBox(height: 12),
                        siteMetallicGoldText(
                          context,
                          l10n.heroSubline,
                          fontSize: heroSubtitleSize,
                          height: 1.45,
                          compact: true,
                          fallbackColor: cs.onSurface.withValues(alpha: 0.72),
                        ),
                        const SizedBox(height: 12),
                        siteMetallicGoldText(
                          context,
                          l10n.heroCloser,
                          fontSize: heroSubtitleSize,
                          fontWeight: FontWeight.w800,
                          height: 1.15,
                          fallbackColor: titleGold,
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          );
        },
      ),
    );
  }
}

class _HeroContabilGestShowcase extends StatelessWidget {
  const _HeroContabilGestShowcase({required this.l10n});

  final AppLocalizations l10n;

  @override
  Widget build(BuildContext context) {
    return SolutionsProductShowcase(
      appName: l10n.solContabilAppsTitle,
      platformLabel: l10n.solAppsPlatformLabel,
      tagline: l10n.solContabilAppsTagline,
      description: l10n.solContabilAppsBody,
      actions: SolutionsAppActionsBlock(
        getAppLabel: l10n.solContabilKnowAppLabel,
        supportPortalLabel: l10n.solContabilAppsSupportPortalLabel,
        productUrl: kPerfectGestContabilIProductUrl,
        supportUrl: kPerfectGestContabilIFaqUrl,
        primaryIcon: Icons.visibility_outlined,
        onPrimary: () => Navigator.of(context).pushNamed(kContabilidadePath),
      ),
      devices: Semantics(
        label: l10n.solShowcaseSemantics,
        child: Wrap(
          spacing: 16,
          runSpacing: 16,
          alignment: WrapAlignment.center,
          children: [
            DeviceFrame(
              title: 'Android 14',
              width: 190,
              height: 338,
              radius: 34,
              imageAsset: 'IMAGENS_APP/Screenshot/contabil_phone_empresa.png',
              imageLeft: 27,
              imageTop: 20,
              imageWidth: 136,
              imageHeight: 297,
              previewCaption: l10n.solPreviewContabilPhoneEmpresa,
              loadImage: true,
            ),
            DeviceFrame(
              title: 'Android tablet',
              width: 228,
              height: 308,
              radius: 26,
              imageAsset: 'IMAGENS_APP/Screenshot/contabil_tablet_lancar.jpg',
              fallbackImageAsset: 'IMAGENS_APP/Screenshot/contabil_tablet_lancar.jpg',
              imageLeft: 27,
              imageTop: 14,
              imageWidth: 174,
              imageHeight: 278,
              previewCaption: l10n.solPreviewContabilTabletLancar,
              loadImage: true,
            ),
          ],
        ),
      ),
    );
  }
}

class _HeroContabilIntro extends StatelessWidget {
  const _HeroContabilIntro({required this.l10n, required this.colorScheme});
  final AppLocalizations l10n;
  final ColorScheme colorScheme;

  @override
  Widget build(BuildContext context) {
    final onSurface = colorScheme.onSurface;
    final gold = Theme.of(context).brightness == Brightness.dark
        ? BrandPalette.goldWarm
        : BrandPalette.goldReadableLight;
    final bodyColor = onSurface.withValues(alpha: 0.88);
    final titleStyle = GoogleFonts.inter(
      fontSize: 16,
      fontWeight: FontWeight.w800,
      height: 1.25,
      color: gold,
    );
    final largeTitleStyle = GoogleFonts.inter(
      fontSize: 22,
      fontWeight: FontWeight.w800,
      height: 1.2,
      color: gold,
    );
    final subtitleStyle = GoogleFonts.inter(
      fontSize: 15,
      fontWeight: FontWeight.w700,
      height: 1.35,
      color: gold,
    );
    final plansIntroStyle = GoogleFonts.inter(
      fontSize: MediaQuery.sizeOf(context).width < 760 ? 18.0 : 21.0,
      fontWeight: FontWeight.w800,
      height: 1.3,
      color: gold,
    );
    final bodyStyle = GoogleFonts.inter(
      fontSize: 14,
      height: 1.5,
      color: bodyColor,
    );
    Widget gold3d(String text, TextStyle style, {bool compact = false}) {
      return siteMetallicGoldText(
        context,
        text,
        fontSize: style.fontSize ?? 14,
        fontWeight: style.fontWeight ?? FontWeight.w400,
        height: style.height ?? 1.2,
        compact: compact,
        fallbackColor: style.color,
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        gold3d(l10n.heroContabilTitle, titleStyle),
        const SizedBox(height: 10),
        gold3d(l10n.heroContabilSistemaFiscal, largeTitleStyle),
        const SizedBox(height: 16),
        _HeroContabilGestShowcase(l10n: l10n),
        const SizedBox(height: 22),
        gold3d(l10n.heroContabilMei2027, subtitleStyle),
        const SizedBox(height: 10),
        gold3d(l10n.heroContabilLead, bodyStyle, compact: true),
        const SizedBox(height: 14),
        gold3d(l10n.heroContabilWhyNowTitle, subtitleStyle),
        const SizedBox(height: 8),
        gold3d(l10n.heroContabilWhyNowBody, bodyStyle, compact: true),
        const SizedBox(height: 10),
        gold3d(l10n.heroContabilBulletPix, bodyStyle, compact: true),
        const SizedBox(height: 6),
        gold3d(l10n.heroContabilBulletLimit, bodyStyle, compact: true),
        const SizedBox(height: 6),
        gold3d(l10n.heroContabilBulletMandatory, bodyStyle, compact: true),
        const SizedBox(height: 14),
        gold3d(l10n.heroContabilFeaturesTitle, subtitleStyle),
        const SizedBox(height: 8),
        gold3d(l10n.heroContabilFeaturesLead, bodyStyle, compact: true),
        const SizedBox(height: 10),
        gold3d(l10n.heroContabilFeatEmit, bodyStyle, compact: true),
        const SizedBox(height: 6),
        gold3d(l10n.heroContabilFeatThermometer, bodyStyle, compact: true),
        const SizedBox(height: 6),
        gold3d(l10n.heroContabilFeatRadar, bodyStyle, compact: true),
        const SizedBox(height: 6),
        gold3d(l10n.heroContabilFeatCashbook, bodyStyle, compact: true),
        const SizedBox(height: 18),
        gold3d(l10n.heroContabilMoreThanApp, largeTitleStyle),
        const SizedBox(height: 8),
        gold3d(l10n.heroContabilPartnerOffice, subtitleStyle),
        const SizedBox(height: 8),
        gold3d(l10n.heroContabilHumanSupport, bodyStyle, compact: true),
        const SizedBox(height: 10),
        gold3d(l10n.heroContabilBulletSupport, bodyStyle, compact: true),
        const SizedBox(height: 6),
        gold3d(l10n.heroContabilBulletGrowth, bodyStyle, compact: true),
        const SizedBox(height: 18),
        gold3d(l10n.heroContabilNoRisk, largeTitleStyle),
        const SizedBox(height: 8),
        gold3d(l10n.heroContabilStartToday, subtitleStyle),
        const SizedBox(height: 8),
        gold3d(l10n.heroContabilAndroid, bodyStyle, compact: true),
        const SizedBox(height: 6),
        gold3d(l10n.heroContabilLgpd, bodyStyle, compact: true),
        const SizedBox(height: 18),
        gold3d(l10n.heroContabilPlansIntro, plansIntroStyle),
        const SizedBox(height: 10),
        gold3d(l10n.heroContabilPlanBasicTitle, subtitleStyle),
        const SizedBox(height: 6),
        gold3d(l10n.heroContabilPlanBasicBody, bodyStyle, compact: true),
        const SizedBox(height: 12),
        gold3d(l10n.heroContabilPlanActiveTitle, subtitleStyle),
        const SizedBox(height: 6),
        gold3d(l10n.heroContabilPlanActiveBody, bodyStyle, compact: true),
        const SizedBox(height: 12),
        const A1QualityCertCard(),
        const SizedBox(height: 14),
        Align(
          alignment: Alignment.centerLeft,
          child: TextButton(
            onPressed: () => openContabilgestFaqPage(context),
            style: TextButton.styleFrom(
              padding: EdgeInsets.zero,
              minimumSize: Size.zero,
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
            ),
            child: DecoratedBox(
              decoration: BoxDecoration(
                border: Border(
                  bottom: BorderSide(
                    color: useMetallicPresentation(context)
                        ? BrandPalette.goldWarm
                        : colorScheme.primary,
                  ),
                ),
              ),
              child: siteMetallicGoldText(
                context,
                l10n.heroContabilFaqLink,
                fontSize: 14,
                fontWeight: FontWeight.w600,
                height: 1.45,
                compact: true,
                fallbackColor: colorScheme.primary,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

/// Vitrine com movimento suave (flutuação) e leve resposta ao hover no web/desktop.
class AnimatedSolutionsSectionContent extends StatefulWidget {
  const AnimatedSolutionsSectionContent({super.key, required this.scrollListenable});
  final ValueListenable<double> scrollListenable;

  @override
  State<AnimatedSolutionsSectionContent> createState() => _AnimatedSolutionsSectionContentState();
}

class _AnimatedSolutionsSectionContentState extends State<AnimatedSolutionsSectionContent> with TickerProviderStateMixin {
  static const int _mockupCount = 4;
  late final AnimationController _floatCtrl = AnimationController(vsync: this, duration: const Duration(seconds: 5));
  late final AnimationController _enterCtrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 1200));
  int _loadedMockupCount = kIsWeb ? 0 : _mockupCount;

  @override
  void initState() {
    super.initState();
    if (kIsWeb) {
      WidgetsBinding.instance.addPostFrameCallback((_) => _scheduleNextMockupImage(0));
    }
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      if (allowRichMotion(context)) {
        _floatCtrl.repeat();
      } else {
        _floatCtrl.value = 0;
      }
      _enterCtrl.forward(from: 0);
    });
  }

  void _scheduleNextMockupImage(int index) {
    if (!mounted || index >= _mockupCount) return;
    Future<void>.delayed(Duration(milliseconds: index * 280), () {
      if (!mounted) return;
      setState(() => _loadedMockupCount = index + 1);
      if (index + 1 < _mockupCount) {
        _scheduleNextMockupImage(index + 1);
      }
    });
  }

  @override
  void dispose() {
    _floatCtrl.dispose();
    _enterCtrl.dispose();
    super.dispose();
  }

  Animation<double> _fadeIn(double begin, double end) {
    return CurvedAnimation(parent: _enterCtrl, curve: Interval(begin, end, curve: Curves.easeOutCubic));
  }

  Animation<Offset> _slideIn(double begin, double end) {
    return Tween<Offset>(begin: const Offset(0, 0.08), end: Offset.zero).animate(
      CurvedAnimation(parent: _enterCtrl, curve: Interval(begin, end, curve: Curves.easeOutCubic)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildProductBlock(
          context,
          l10n,
          appName: l10n.solBarberAppsTitle,
          tagline: l10n.solBarberAppsTagline,
          body: l10n.solBarberAppsBody,
          mockupStartIndex: 0,
          phoneFrame: DeviceFrame(
            title: 'Android 14',
            width: 190,
            height: 338,
            radius: 34,
            imageAsset: 'IMAGENS_APP/Screenshot/barber_phone_agenda.png',
            fallbackImageAsset: 'IMAGENS_APP/Screenshot/barber_phone_agenda.png',
            imageLeft: 27,
            imageTop: 20,
            imageWidth: 136,
            imageHeight: 297,
            previewCaption: l10n.solPreviewBarberPhoneAgenda,
            loadImage: _loadedMockupCount > 0,
          ),
          tabletFrame: DeviceFrame(
            title: 'Android tablet',
            width: 228,
            height: 308,
            radius: 26,
            imageAsset: 'IMAGENS_APP/Screenshot/barber_tablet_agenda.jpg',
            fallbackImageAsset: 'IMAGENS_APP/Screenshot/barber_tablet_agenda.jpg',
            imageLeft: 30,
            imageTop: 16,
            imageWidth: 168,
            imageHeight: 276,
            previewCaption: l10n.solPreviewBarberTabletAgenda,
            loadImage: _loadedMockupCount > 1,
          ),
          actions: SolutionsAppActionsBlock(
            getAppLabel: l10n.solAppsGetAppLabel,
            supportPortalLabel: l10n.solAppsSupportPortalLabel,
            productUrl: kPerfectGestBarberProductUrl,
            supportUrl: kPerfectGestBarberFaqUrl,
            hashtags: l10n.solBarberAppsHashtags,
          ),
          fadeBegin: 0.04,
          fadeEnd: 0.40,
        ),
        const SizedBox(height: 20),
        _buildProductBlock(
          context,
          l10n,
          appName: l10n.solAppsTitle,
          tagline: l10n.solAppsTagline,
          body: l10n.solAppsBody,
          mockupStartIndex: 2,
          phoneFrame: DeviceFrame(
            title: 'Android 14',
            width: 190,
            height: 338,
            radius: 34,
            imageAsset: 'IMAGENS_APP/Screenshot/phone_03_inicio.png',
            fallbackImageAsset: 'IMAGENS_APP/Screenshot/PerfectGest (1).png',
            imageLeft: 27,
            imageTop: 20,
            imageWidth: 136,
            imageHeight: 297,
            previewCaption: l10n.solPreviewPhoneInicio,
            loadImage: _loadedMockupCount > 2,
          ),
          tabletFrame: DeviceFrame(
            title: 'Android tablet',
            width: 228,
            height: 308,
            radius: 26,
            imageAsset: 'IMAGENS_APP/Screenshot/tablet_01_inicio.jpg',
            fallbackImageAsset: 'IMAGENS_APP/Screenshot/tablet_01_inicio.jpg',
            imageLeft: 30,
            imageTop: 16,
            imageWidth: 168,
            imageHeight: 276,
            previewCaption: l10n.solPreviewTabletInicio,
            loadImage: _loadedMockupCount > 3,
          ),
          actions: SolutionsAppActionsBlock(
            getAppLabel: l10n.solAppsGetAppLabel,
            supportPortalLabel: l10n.solAppsSupportPortalLabel,
            productUrl: kPerfectGestIProductUrl,
            supportUrl: kAppSupportFaqUrl,
            hashtags: l10n.solAppsHashtags,
          ),
          fadeBegin: 0.18,
          fadeEnd: 0.58,
        ),
        const SizedBox(height: 12),
        FadeTransition(
          opacity: _fadeIn(0.36, 0.90),
          child: SlideTransition(
            position: _slideIn(0.36, 0.90),
            child: SectionText(
              title: l10n.solWebTitle,
              body: l10n.solWebBody,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildProductBlock(
    BuildContext context,
    AppLocalizations l10n, {
    required String appName,
    required String tagline,
    required String body,
    required int mockupStartIndex,
    required DeviceFrame phoneFrame,
    required DeviceFrame tabletFrame,
    required SolutionsAppActionsBlock actions,
    required double fadeBegin,
    required double fadeEnd,
  }) {
    return FadeTransition(
      opacity: _fadeIn(fadeBegin, fadeEnd),
      child: SlideTransition(
        position: _slideIn(fadeBegin, fadeEnd),
        child: SolutionsProductShowcase(
          appName: appName,
          platformLabel: l10n.solAppsPlatformLabel,
          tagline: tagline,
          description: body,
          actions: actions,
          devices: AnimatedBuilder(
            animation: Listenable.merge([_floatCtrl, widget.scrollListenable]),
            builder: (context, _) {
              return Semantics(
                label: l10n.solShowcaseSemantics,
                child: Wrap(
                  spacing: 16,
                  runSpacing: 16,
                  alignment: WrapAlignment.center,
                  children: [
                    _floatedDevice(mockupStartIndex, phoneFrame),
                    _floatedDevice(mockupStartIndex + 1, tabletFrame),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _floatedDevice(int index, Widget child) {
    final motion = allowRichMotion(context);
    final t = _floatCtrl.value;
    final scroll = widget.scrollListenable.value;
    final dy = motion ? 5.0 * math.sin(2 * math.pi * t + index * 1.05) : 0.0;
    final px = motion ? scroll * 0.012 * (index - 1.5) : 0.0;
    final rotY = motion ? 0.055 * math.sin(2 * math.pi * t * 0.65 + index * 0.9) : 0.0;
    return RepaintBoundary(
      child: _HoverLift(
        child: Transform(
          alignment: Alignment.center,
          transform: Matrix4.identity()
            ..setEntry(3, 2, 0.001)
            ..rotateY(rotY),
          child: Transform.translate(offset: Offset(px, dy), child: child),
        ),
      ),
    );
  }
}

/// Portfolio: entrada escalonada + ícones de competências com micro-animação.
class PortfolioMotionBlock extends StatefulWidget {
  const PortfolioMotionBlock({super.key});

  @override
  State<PortfolioMotionBlock> createState() => _PortfolioMotionBlockState();
}

class _PortfolioMotionBlockState extends State<PortfolioMotionBlock> with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(vsync: this, duration: const Duration(milliseconds: 1400));

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _c.forward();
    });
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        FadeTransition(
          opacity: CurvedAnimation(parent: _c, curve: const Interval(0.0, 0.4, curve: Curves.easeOutCubic)),
          child: SlideTransition(
            position: Tween<Offset>(begin: const Offset(0, 0.06), end: Offset.zero).animate(
              CurvedAnimation(parent: _c, curve: const Interval(0.0, 0.4, curve: Curves.easeOutCubic)),
            ),
            child: SectionText(
              title: l10n.portDifferentialsTitle,
              body: l10n.portDifferentialsBody,
            ),
          ),
        ),
        const SizedBox(height: 18),
        AnimatedBuilder(
          animation: _c,
          builder: (context, _) {
            return Wrap(
              spacing: 10,
              runSpacing: 10,
              children: [
                _demoChip(context, Icons.architecture, l10n.portChipCleanArch, 0, kTecnologiaTopicCleanArch),
                _demoChip(context, Icons.security, l10n.portChipSecurity, 1, kTecnologiaTopicSeguranca),
                _demoChip(context, Icons.trending_up, l10n.portChipScale, 2, kTecnologiaTopicEscala),
                _demoChip(context, Icons.hub, l10n.portChipFullStack, 3, kTecnologiaTopicFullStack),
              ],
            );
          },
        ),
        const SizedBox(height: 14),
        Wrap(
          spacing: 10,
          runSpacing: 10,
          children: [
            ActionChip(
              avatar: Icon(Icons.memory_rounded, size: 18, color: Theme.of(context).colorScheme.primary),
              label: Text(l10n.portBtnPartners),
              onPressed: () => openTecnologiasPage(context),
              side: BorderSide(color: Theme.of(context).colorScheme.outline),
              backgroundColor: Theme.of(context).colorScheme.surface,
            ),
            ActionChip(
              avatar: Icon(Icons.cloud_done_rounded, size: 18, color: Theme.of(context).colorScheme.primary),
              label: Text(l10n.portBtnCloud),
              onPressed: () => Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => const SolucoesNuvemPage(),
                ),
              ),
              side: BorderSide(color: Theme.of(context).colorScheme.outline),
              backgroundColor: Theme.of(context).colorScheme.surface,
            ),
          ],
        ),
      ],
    );
  }

  Widget _demoChip(BuildContext context, IconData icon, String label, int index, String topicId) {
    final cs = Theme.of(context).colorScheme;
    final start = 0.35 + index * 0.12;
    final end = (start + 0.35).clamp(0.0, 1.0);
    final v = CurvedAnimation(parent: _c, curve: Interval(start, end, curve: Curves.elasticOut)).value;
    return Opacity(
      opacity: v.clamp(0.0, 1.0),
      child: Transform.scale(
        scale: 0.85 + 0.15 * v,
        child: ActionChip(
          avatar: Icon(icon, size: 18, color: cs.primary),
          label: Text(label, style: const TextStyle(fontSize: 12)),
          onPressed: () => openTecnologiasPage(context, initialTopic: topicId),
          side: BorderSide(color: cs.outline),
          backgroundColor: cs.surface,
        ),
      ),
    );
  }
}

/// Contato: entrada + CTA com pulse; botão principal abre WhatsApp com texto inicial.
class ContactMotionBlock extends StatefulWidget {
  const ContactMotionBlock({super.key});

  @override
  State<ContactMotionBlock> createState() => _ContactMotionBlockState();
}

class _ContactMotionBlockState extends State<ContactMotionBlock> with TickerProviderStateMixin {
  late final AnimationController _enter = AnimationController(vsync: this, duration: const Duration(milliseconds: 900));
  late final AnimationController _pulse = AnimationController(vsync: this, duration: const Duration(milliseconds: 2200));

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      _enter.forward();
      if (allowRichMotion(context)) _pulse.repeat(reverse: true);
    });
  }

  @override
  void dispose() {
    _enter.dispose();
    _pulse.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final motion = allowRichMotion(context);
    final cs = Theme.of(context).colorScheme;
    final l10n = AppLocalizations.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Semantics(
          label: l10n.contactSemantics,
          child: Wrap(
            spacing: 10,
            runSpacing: 10,
            children: [
              ActionChip(
                avatar: Icon(Icons.chat_rounded, size: 18, color: cs.primary),
                label: const Text('+55 51 989045442'),
                onPressed: _openWhatsApp,
                side: BorderSide(color: cs.outline),
                backgroundColor: cs.surface,
              ),
              ActionChip(
                avatar: Icon(Icons.how_to_reg_outlined, size: 18, color: cs.primary),
                label: Text(l10n.navPreCadastro, style: const TextStyle(fontSize: 12.5)),
                onPressed: () => openPreCadastroPage(context),
                side: BorderSide(color: cs.outline),
                backgroundColor: cs.surface,
              ),
              ActionChip(
                avatar: Icon(Icons.alternate_email_rounded, size: 18, color: cs.primary),
                label: Text(kEmailSac, style: const TextStyle(fontSize: 12.5)),
                onPressed: _openSacEmail,
                side: BorderSide(color: cs.outline),
                backgroundColor: cs.surface,
              ),
            ],
          ),
        ),
        const SizedBox(height: 18),
        FadeTransition(
          opacity: CurvedAnimation(parent: _enter, curve: const Interval(0.0, 0.55, curve: Curves.easeOut)),
          child: SlideTransition(
            position: Tween<Offset>(begin: const Offset(0, 0.06), end: Offset.zero).animate(
              CurvedAnimation(parent: _enter, curve: const Interval(0.0, 0.55, curve: Curves.easeOutCubic)),
            ),
            child: SectionText(
              title: l10n.contactCtaTitle,
              body: l10n.contactCtaBody,
            ),
          ),
        ),
        const SizedBox(height: 18),
        FadeTransition(
          opacity: CurvedAnimation(parent: _enter, curve: const Interval(0.35, 1.0, curve: Curves.easeOut)),
          child: ScaleTransition(
            scale: motion
                ? Tween<double>(begin: 1.0, end: 1.045).animate(CurvedAnimation(parent: _pulse, curve: Curves.easeInOut))
                : const AlwaysStoppedAnimation<double>(1.0),
            child: sitePrimaryActionButton(
              context: context,
              label: l10n.contactBtnSend,
              icon: Icons.send_rounded,
              onPressed: () => _openWhatsApp(
                prefilledBody: l10n.contactWhatsappPrefilled,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _HoverLift extends StatefulWidget {
  const _HoverLift({required this.child});
  final Widget child;

  @override
  State<_HoverLift> createState() => _HoverLiftState();
}

class _HoverLiftState extends State<_HoverLift> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      child: AnimatedScale(
        scale: _hover ? 1.03 : 1.0,
        duration: const Duration(milliseconds: 220),
        curve: Curves.easeOutCubic,
        child: widget.child,
      ),
    );
  }
}

class DeviceFrame extends StatelessWidget {
  const DeviceFrame({
    super.key,
    required this.title,
    required this.width,
    required this.height,
    required this.radius,
    required this.imageAsset,
    this.fallbackImageAsset,
    required this.imageLeft,
    required this.imageTop,
    required this.imageWidth,
    required this.imageHeight,
    this.withDesktopBar = false,
    this.previewCaption,
    this.loadImage = true,
  });

  final String title;
  final double width;
  final double height;
  final double radius;
  final String imageAsset;
  final String? fallbackImageAsset;
  final double imageLeft;
  final double imageTop;
  final double imageWidth;
  final double imageHeight;
  final bool withDesktopBar;

  /// Se definido, o mockup abre a captura em tamanho grande ao toque/clique.
  final String? previewCaption;
  final bool loadImage;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final codeStyle = GoogleFonts.jetBrainsMono(textStyle: TextStyle(color: cs.primary, fontSize: 11));
    return LayoutBuilder(
      builder: (context, constraints) {
        final maxW = constraints.hasBoundedWidth && constraints.maxWidth.isFinite
            ? constraints.maxWidth
            : MediaQuery.sizeOf(context).width;
        final safeW = math.max(maxW, 1.0);
        final scale = math.min(1.0, safeW / width);
        Widget frame = SizedBox(
          width: width * scale,
          height: height * scale,
          child: FittedBox(
            fit: BoxFit.fill,
            alignment: Alignment.topCenter,
            child: SizedBox(
              width: width,
              height: height,
              child: Builder(
                builder: (context) {
                  final dpr = MediaQuery.devicePixelRatioOf(context);
                  final decodeW = (imageWidth * dpr).round().clamp(1, 4096);
                  final decodeH = (imageHeight * dpr).round().clamp(1, 4096);
                  return Container(
                    clipBehavior: Clip.antiAlias,
                    decoration: BoxDecoration(
                      color: isDark ? const Color(0xFF181818) : const Color(0xFFF2F4F5),
                      borderRadius: BorderRadius.circular(radius),
                      border: Border.all(color: cs.primary.withValues(alpha: 0.45)),
                    ),
                    child: Stack(
                      clipBehavior: Clip.hardEdge,
                      children: [
                        if (withDesktopBar)
                          Positioned(
                            left: 0,
                            right: 0,
                            top: 0,
                            child: ClipRRect(
                              borderRadius: BorderRadius.vertical(top: Radius.circular(radius)),
                              child: SizedBox(height: 28, child: ColoredBox(color: cs.surfaceContainerHigh)),
                            ),
                          ),
                        Positioned(
                          left: imageLeft,
                          top: imageTop,
                          width: imageWidth,
                          height: imageHeight,
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: ColoredBox(
                              color: isDark ? const Color(0xFF0C0C0C) : const Color(0xFFE4E7EA),
                              child: loadImage
                                  ? buildScreenshotAssetImage(
                                      assetPath: imageAsset,
                                      fallbackAssetPath: fallbackImageAsset,
                                      fit: BoxFit.cover,
                                      alignment: Alignment.topCenter,
                                      cacheWidth: decodeW,
                                      cacheHeight: decodeH,
                                      brokenPlaceholder: ColoredBox(color: cs.surfaceContainerHigh),
                                    )
                                  : ColoredBox(color: cs.surfaceContainerHigh),
                            ),
                          ),
                        ),
                        Positioned(left: 10, bottom: 8, child: Text(title, style: codeStyle)),
                        if (previewCaption != null)
                          Positioned(
                            right: 8,
                            top: 8,
                            child: Icon(
                              Icons.zoom_out_map_rounded,
                              size: 16,
                              color: cs.primary.withValues(alpha: 0.85),
                            ),
                          ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ),
        );

        if (previewCaption == null) return frame;

        final l10n = AppLocalizations.of(context);
        final caption = previewCaption!;
        return Tooltip(
          message: l10n.solShowcaseTapToExpand,
          child: Semantics(
            button: true,
            label: '$caption. ${l10n.solShowcaseTapToExpand}',
            child: Material(
              color: Colors.transparent,
              child: InkWell(
                borderRadius: BorderRadius.circular(radius * scale),
                onTap: () => showSolutionScreenshotPreview(
                  context,
                  imageAsset: imageAsset,
                  fallbackImageAsset: fallbackImageAsset,
                  title: caption,
                ),
                child: frame,
              ),
            ),
          ),
        );
      },
    );
  }
}

class SectionCard extends StatelessWidget {
  const SectionCard({super.key, required this.title, required this.child});
  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: 'Secao $title',
      child: Padding(
        padding: const EdgeInsets.fromLTRB(24, 10, 24, 12),
        child: SiteSectionPanel(
          radius: 18,
          padding: const EdgeInsets.all(22),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Semantics(
                header: true,
                child: siteSectionTitle(context, title),
              ),
              const SizedBox(height: 14),
              child,
            ],
          ),
        ),
      ),
    );
  }
}

class _DeferredSectionSkeleton extends StatelessWidget {
  const _DeferredSectionSkeleton({required this.title, required this.estimatedHeight, super.key});

  final String title;
  final double estimatedHeight;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 10, 24, 12),
      child: SiteSectionPanel(
        radius: 18,
        padding: const EdgeInsets.all(22),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            siteSectionTitle(context, title, fontSize: 20),
            const SizedBox(height: 12),
            Container(
              width: double.infinity,
              height: estimatedHeight,
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.surface.withValues(alpha: 0.9),
                borderRadius: BorderRadius.circular(10),
                border: Border.all(
                  color: Theme.of(context).colorScheme.outline.withValues(alpha: 0.45),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class SolutionsAppActionsBlock extends StatelessWidget {
  const SolutionsAppActionsBlock({
    super.key,
    required this.getAppLabel,
    required this.supportPortalLabel,
    required this.productUrl,
    required this.supportUrl,
    this.hashtags,
    this.onPrimary,
    this.primaryIcon = Icons.download_rounded,
  });

  final String getAppLabel;
  final String supportPortalLabel;
  final String productUrl;
  final String supportUrl;
  final String? hashtags;
  final VoidCallback? onPrimary;
  final IconData primaryIcon;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Semantics(
      label: getAppLabel,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            spacing: 12,
            runSpacing: 10,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              sitePrimaryActionButton(
                context: context,
                label: getAppLabel,
                icon: primaryIcon,
                onPressed: onPrimary ??
                    () => launchUrl(
                          Uri.parse(productUrl),
                          mode: LaunchMode.externalApplication,
                          webOnlyWindowName: kIsWeb ? '_blank' : null,
                        ),
              ),
              siteMetallicOutlinedButton(
                context: context,
                label: supportPortalLabel,
                icon: Icons.support_agent_outlined,
                onPressed: () => launchUrl(
                  Uri.parse(supportUrl),
                  mode: LaunchMode.externalApplication,
                  webOnlyWindowName: kIsWeb ? '_blank' : null,
                ),
              ),
            ],
          ),
          if (hashtags != null) ...[
            const SizedBox(height: 14),
            siteMetallicGoldText(
              context,
              hashtags!,
              fontSize: 12,
              height: 1.4,
              compact: true,
              fallbackColor: cs.onSurfaceVariant.withValues(alpha: 0.85),
            ),
          ],
        ],
      ),
    );
  }
}

class SectionText extends StatelessWidget {
  const SectionText({super.key, required this.title, required this.body});
  final String title;
  final String body;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: title,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          siteSectionTitle(context, title, fontSize: 19),
          const SizedBox(height: 8),
          siteMetallicGoldText(
            context,
            body,
            fontSize: 15,
            height: 1.5,
            compact: true,
            fallbackColor: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.85),
          ),
        ],
      ),
    );
  }
}

