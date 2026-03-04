import 'package:flutter/material.dart';
import 'package:salondespa/core/l10n/app_localizations.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:provider/provider.dart';

import 'core/router/app_router.dart';
import 'core/theme/app_theme.dart';
import 'core/theme/dark_theme.dart';
import 'features/auth/providers/auth_provider.dart';
import 'features/booking/providers/booking_provider.dart';
import 'features/services/providers/services_provider.dart';
import 'features/settings/providers/settings_provider.dart';

/// Root widget — providers, theme, locale, and routing.
class BoldBeautyApp extends StatelessWidget {
  const BoldBeautyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) {
          final p = SettingsProvider();
          p.loadSettings();
          return p;
        }),
        ChangeNotifierProvider(create: (_) {
          final p = AuthProvider();
          p.checkAuthState();
          return p;
        }),
        ChangeNotifierProvider(create: (_) => ServicesProvider()),
        ChangeNotifierProvider(create: (_) => BookingProvider()),
      ],
      child: Consumer<SettingsProvider>(
        builder: (context, settings, _) {
          return MaterialApp(
            title: 'Bold Beauty Lounge',
            debugShowCheckedModeBanner: false,

            // ─── Theme ──────────────────────────────────
            theme: AppTheme.light,
            darkTheme: DarkTheme.dark,
            themeMode: settings.themeMode,

            // ─── Locale ─────────────────────────────────
            locale: settings.locale,
            supportedLocales: AppLocalizations.supportedLocales,
            localizationsDelegates: const [
              AppLocalizations.delegate,
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],

            // ─── Routing ────────────────────────────────
            initialRoute: AppRouter.splash,
            onGenerateRoute: AppRouter.generateRoute,
          );
        },
      ),
    );
  }
}
