import 'dart:io';
import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import '../routes/app_routes.dart';

class CameraScreen extends StatefulWidget {
  const CameraScreen({super.key});

  @override
  State<CameraScreen> createState() => _CameraScreenState();
}

class _CameraScreenState extends State<CameraScreen> {
  CameraController? _controller;
  late List<CameraDescription> _cameras;
  bool _isReady = false;

  @override
  void initState() {
    super.initState();
    _initCamera();

  }

  Future<void> _initCamera() async {
    _cameras = await availableCameras();
    _controller = CameraController(_cameras[0], ResolutionPreset.high);

    await _controller!.initialize();
    setState(() => _isReady = true);
  }




  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }

  Future<void> _captureImage() async {
    final image = await _controller!.takePicture();
    Navigator.pushNamed(context, AppRoutes.preview, arguments: File(image.path));
  }

  @override
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: !_isReady
          ? const Center(child: CircularProgressIndicator())
          : Column(
        children: [
          Expanded(
            child: CameraPreview(_controller!),
          ),
          Padding(
            padding: const EdgeInsets.only(bottom: 40.0,top: 30),
            child: Center(
              child: FloatingActionButton(
                onPressed: _captureImage,
                backgroundColor: const Color(0xFF00D9F5),
                child: const Icon(Icons.camera_alt, color: Colors.black),
              ),
            ),
          ),
        ],
      ),
    );
  }

}
