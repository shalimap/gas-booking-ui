import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';
import '../core/theme/theme_provider.dart';
import '../core/localization/locale_provider.dart';
import '../features/auth/presentation/providers/auth_ui_provider.dart';
import '../features/home/presentation/providers/home_provider.dart';

class AppProviders {
  AppProviders._();

  static List<SingleChildWidget> get providers => [
        ChangeNotifierProvider(create: (_) => ThemeProvider()),
        ChangeNotifierProvider(create: (_) => LocaleProvider()),
        ChangeNotifierProvider(create: (_) => AuthUiProvider()),
        ChangeNotifierProvider(create: (_) => HomeProvider()),
      ];
}
