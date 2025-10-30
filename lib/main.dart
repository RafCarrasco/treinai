import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:treinai/design/theme.dart';
import 'firebase_options.dart';
import 'package:provider/provider.dart';
import 'core/theme/theme_controller.dart';
import 'core/router/app_router.dart';
import 'core/auth/auth_state.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  final themeController = ThemeController();
  await themeController.load();
  final authState = AuthState();
  await authState.bootstrap();

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider.value(value: themeController),
        ChangeNotifierProvider.value(value: authState),
      ],
      child: const TreinaiApp(),
    ),
  );
}

class TreinaiApp extends StatelessWidget {
  const TreinaiApp({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = context.watch<ThemeController>();
    final router = buildRouter(context.read<AuthState>());

    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      title: 'Treinaí',
      theme: buildLightTheme(),
      darkTheme: buildDarkTheme(),
      themeMode: ThemeMode.dark,
      routerConfig: router,
    );
  }
}
