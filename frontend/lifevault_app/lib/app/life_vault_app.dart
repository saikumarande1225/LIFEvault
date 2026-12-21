import 'package:lifevault_app/core/theme/app_theme.dart';
import 'package:lifevault_app/features/auth/welcome_screen.dart';
import 'package:material_ui/material_ui.dart';

class LifeVaultApp extends StatelessWidget {
  const LifeVaultApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'LIFEVault',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      home: const WelcomeScreen(),
    );
  }
}
