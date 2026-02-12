import 'package:flutter/material.dart';
import '../routes/app_routes.dart';

class ImageSourceScreen extends StatelessWidget {
  const ImageSourceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Select Source")),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _neonButton(context, 'Use Camera', Icons.camera_alt, AppRoutes.camera),
            const SizedBox(height: 20),
            _neonButton(context, 'Choose from Gallery', Icons.photo_library, AppRoutes.gallery),
          ],
        ),
      ),
    );
  }

  Widget _neonButton(BuildContext context, String label, IconData icon, String route) {
    return ElevatedButton.icon(
      onPressed: () => Navigator.pushNamed(context, route),
      icon: Icon(icon, color: Colors.black),
      label: Text(label),
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color(0xFF00F5A0),
        foregroundColor: Colors.black,
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        elevation: 10,
      ),
    );
  }
}
