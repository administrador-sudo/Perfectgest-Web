import 'package:flutter_web_plugins/flutter_web_plugins.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter/scheduler.dart';

import 'app_theme.dart';
import 'company_legal.dart';
import 'l10n/app_localizations.dart';
import 'locale_controller.dart';
import 'seo_meta_stub.dart' if (dart.library.html) 'seo_meta_web.dart' as seo_meta;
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
import 'site_fonts.dart';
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
          builder: (_) => const _VoltaHomeEstatica(),
        );
    }
  }
}

class _VoltaHomeEstatica extends StatelessWidget {
  const _VoltaHomeEstatica();

  @override
  Widget build(BuildContext context) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      seo_meta.leaveToSiteHome();
    });
    return const SizedBox.shrink();
  }
}
