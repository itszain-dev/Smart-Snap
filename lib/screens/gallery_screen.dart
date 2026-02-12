import 'dart:io';
import 'package:flutter/material.dart';
import 'package:photo_manager/photo_manager.dart';
import '../routes/app_routes.dart';

class GalleryScreen extends StatefulWidget {
  const GalleryScreen({super.key});

  @override
  State<GalleryScreen> createState() => _GalleryScreenState();
}

class _GalleryScreenState extends State<GalleryScreen> {
  List<AssetEntity> images = [];

  @override
  void initState() {
    super.initState();
    _loadImages();
  }

  Future<void> _loadImages() async {
    final permitted = await PhotoManager.requestPermissionExtend();
    if (!permitted.isAuth) return;

    List<AssetPathEntity> albums = await PhotoManager.getAssetPathList(
      type: RequestType.image,
    );

    final recentAlbum = albums.first;
    final files = await recentAlbum.getAssetListPaged(page: 0, size: 60);

    setState(() => images = files);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Gallery",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        backgroundColor: Color(0xFF0F2027),
      ),
      body: Container(
        decoration: const BoxDecoration(
          color: Color(0xFF2C5364),
        ),
        child: images.isEmpty
            ? Center(child: _neonLoadingIndicator())
            : GridView.builder(
                padding: const EdgeInsets.all(8),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  crossAxisSpacing: 6,
                  mainAxisSpacing: 6,
                ),
                itemCount: images.length,
                itemBuilder: (context, index) {
                  final asset = images[index];
                  return FutureBuilder<File?>(
                    future: asset.file,
                    builder: (context, snapshot) {
                      final file = snapshot.data;
                      if (file == null) return const SizedBox();
                      return GestureDetector(
                        onTap: () {
                          Navigator.pushNamed(
                            context,
                            AppRoutes.preview,
                            arguments: file,
                          );
                        },
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(10),
                          child: Image.file(file, fit: BoxFit.cover),
                        ),
                      );
                    },
                  );
                },
              ),
      ),
    );
  }
}

Widget _neonLoadingIndicator() {
  return const CircularProgressIndicator(
    strokeWidth: 6,
    valueColor: AlwaysStoppedAnimation<Color>(Color(0xFF00F5A0)), // Neon green
    backgroundColor: Colors.transparent,
  );
}
