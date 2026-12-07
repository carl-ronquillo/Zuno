import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:zuno/core/router/app_router.dart';
import 'package:zuno/core/theme/zuno_theme.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const ProviderScope(child: ZunoApp()));
}

final class ZunoApp extends ConsumerWidget {
  const ZunoApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(appRouterProvider);
    final themeMode = ref.watch(themeModeProvider);

    return MaterialApp.router(
      title: 'Zuno',
      debugShowCheckedModeBanner: false,
      theme: ZunoTheme.light(),
      darkTheme: ZunoTheme.dark(),
      themeMode: themeMode,
      routerConfig: router,
    );
  }
}
