import 'dart:io';
import 'package:flutter/material.dart';
import '../routes/app_routes.dart';

class PreviewScreen extends StatelessWidget {
  const PreviewScreen({super.key});

  // Helper to get image dimensions
  Future<Size> _getImageSize(File file) async {
    final decoded = await decodeImageFromList(file.readAsBytesSync());
    return Size(decoded.width.toDouble(), decoded.height.toDouble());
  }

  @override
  Widget build(BuildContext context) {
    final File imageFile = ModalRoute.of(context)!.settings.arguments as File;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Preview",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        backgroundColor: const Color(0xFF0F2027),
        automaticallyImplyLeading: false,
      ),
      body: Container(
        decoration: const BoxDecoration(
          color: Color(0xFF2C5364),
        ),
        child: Column(
          children: [
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: FutureBuilder<Size>(
                  future: _getImageSize(imageFile),
                  builder: (context, snapshot) {
                    if (snapshot.hasData) {
                      final aspectRatio =
                          snapshot.data!.width / snapshot.data!.height;
                      return AspectRatio(
                        aspectRatio: aspectRatio,
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(20),
                          child: Image.file(imageFile, fit: BoxFit.contain),
                        ),
                      );
                    } else {
                      return const Center(child: CircularProgressIndicator());
                    }
                  },
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _neonButton(
                    context,
                    label: "Change",
                    icon: Icons.image,
                    onTap: () => Navigator.pop(context),
                  ),
                  _neonButton(
                    context,
                    label: "Analyze",
                    icon: Icons.analytics_outlined,
                    onTap: () => Navigator.pushNamed(
                      context,
                      AppRoutes.result,
                      arguments: imageFile,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 10),
          ],
        ),
      ),
    );
  }

  Widget _neonButton(
    BuildContext context, {
    required String label,
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          color: Colors.tealAccent,
        ),
        child: Row(
          children: [
            Icon(icon, color: Colors.black87, size: 20),
            const SizedBox(width: 10),
            Text(
              label,
              style: const TextStyle(
                color: Colors.black87,
                fontWeight: FontWeight.w700,
                fontSize: 16,
                letterSpacing: 0.5,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
