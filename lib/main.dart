import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'core/theme.dart';
import 'features/notices/data/notice_repository_impl.dart';
import 'features/notices/domain/notice_repository.dart';
import 'features/notices/presentation/notices_screen.dart';

final _router = GoRouter(
  routes: [GoRoute(path: '/', builder: (_, _) => const NoticesScreen())],
);

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized();
  final repository = createNoticeRepository(
    await SharedPreferences.getInstance(),
  );
  runApp(
    EasyLocalization(
      supportedLocales: const [Locale('en'), Locale('bn')],
      path: 'assets/translations',
      fallbackLocale: const Locale('en'),
      child: ProviderScope(
        retry: (_, _) => null, // show errors; the user decides when to retry
        overrides: [noticeRepositoryProvider.overrideWithValue(repository)],
        child: const App(),
      ),
    ),
  );
}

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp.router(
    debugShowCheckedModeBanner: false,
    theme: appTheme(Brightness.light),
    darkTheme: appTheme(Brightness.dark),
    localizationsDelegates: [
      ...context.localizationDelegates,
      ...GlobalMaterialLocalizations.delegates,
    ],
    supportedLocales: context.supportedLocales,
    locale: context.locale,
    routerConfig: _router,
  );
}
