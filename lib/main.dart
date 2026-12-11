import 'package:flutter/material.dart';
import 'screens/splash_screen.dart';
import 'theme/app_theme.dart';

void main() => runApp(const JalanYukApp());

class JalanYukApp extends StatelessWidget {
  const JalanYukApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'JalanYuk Travel',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      // Di layar lebar (Chrome) tampilan dibatasi seperti kolom ponsel agar rapi.
      builder: (context, child) => ColoredBox(
        color: AppColors.outside,
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 560),
            child: child ?? const SizedBox(),
          ),
        ),
      ),
      home: const SplashScreen(),
    );
  }
}
