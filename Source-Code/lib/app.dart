import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'providers/app_state_provider.dart';
import 'screens/shell/app_shell.dart';
import 'theme/app_theme.dart';

class TensivaApp extends StatelessWidget {
  const TensivaApp({super.key});

  @override
  Widget build(BuildContext context) {
    final themeMode = context.watch<AppStateProvider>().themeMode;

    return MaterialApp(
      title: 'Tensiva',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      darkTheme: AppTheme.dark(),
      themeMode: themeMode,
      home: const AppShell(),
    );
  }
}
