import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'core/localization/l10n/app_localizations.dart';
import 'app/providers.dart';
import 'app/routes/app_router.dart';
import 'core/theme/app_theme.dart';
import 'core/theme/theme_provider.dart';
import 'core/localization/locale_provider.dart';
import 'core/utils/screen_util_setup.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(
    MultiProvider(
      providers: AppProviders.providers,
      child: const GasBookingApp(),
    ),
  );
}

class GasBookingApp extends StatelessWidget {
  const GasBookingApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilSetup(
      child: Consumer2<ThemeProvider, LocaleProvider>(
        builder: (context, themeProvider, localeProvider, child) {
          return MaterialApp.router(
            title: 'Gas Booking',
            debugShowCheckedModeBanner: false,
            
            // Theme setup
            themeMode: themeProvider.themeMode,
            theme: AppTheme.lightTheme,
            darkTheme: AppTheme.darkTheme,
            
            // Localization setup
            locale: localeProvider.locale,
            supportedLocales: const [
              Locale('en'),
              Locale('ar'),
            ],
            localizationsDelegates: const [
              AppLocalizations.delegate,
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],
            
            // Routing setup
            routerConfig: AppRouter.router,
            
            builder: (context, child) {
              // Ensure consistent layout structure across locales
              return Directionality(
                textDirection: localeProvider.locale.languageCode == 'ar'
                    ? TextDirection.rtl
                    : TextDirection.ltr,
                child: child!,
              );
            },
          );
        },
      ),
    );
  }
}
