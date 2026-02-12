// app.dart

import 'package:flutter/material.dart';
import 'screens/camera_screen.dart';
import 'screens/gallery_screen.dart';
import 'screens/preview_screen.dart';
import 'screens/result_screen.dart';
import 'routes/app_routes.dart';
import 'screens/welcome_screen.dart';
import 'core/app_theme.dart';

class SmartSnapApp extends StatelessWidget {
  const SmartSnapApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Smart Snap',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.darkTheme, // Custom dark futuristic theme
      initialRoute: '/',
      routes: {
        '/': (context) => const WelcomeScreen(),
        AppRoutes.camera: (context) => const CameraScreen(),
        AppRoutes.preview: (context) => const PreviewScreen(),
        AppRoutes.result: (context) => const ResultScreen(),
        AppRoutes.gallery: (context) => const GalleryScreen(),
      },
    );
  }
}
