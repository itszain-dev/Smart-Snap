import 'dart:io';
import 'package:flutter/material.dart';
import 'package:google_mlkit_image_labeling/google_mlkit_image_labeling.dart';
import '../services/image_label_service.dart';

class ResultScreen extends StatefulWidget {
  const ResultScreen({super.key});

  @override
  State<ResultScreen> createState() => _ResultScreenState();
}

class _ResultScreenState extends State<ResultScreen> {
  late File _imageFile;
  late Future<List<ImageLabel>> _labels;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _imageFile = ModalRoute.of(context)!.settings.arguments as File;
    _labels = ImageLabelService().processImage(_imageFile);
  }

  Color _confidenceColor(double confidence) {
    if (confidence > 0.85) return Colors.greenAccent;
    if (confidence > 0.6) return Colors.orangeAccent;
    return Colors.redAccent;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Analysis Results",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        backgroundColor: Color(0xFF0F2027),
        automaticallyImplyLeading: false,
      ),
      body: Container(
        decoration: const BoxDecoration(
          color: Color(0xFF2C5364),
        ),
        child: Column(
          children: [
            Expanded(
              child: FutureBuilder<List<ImageLabel>>(
                future: _labels,
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return Center(child: _neonLoadingIndicator());
                  }

                  final labels = snapshot.data ?? [];

                  if (labels.isEmpty) {
                    return const Center(
                      child: Text(
                        "No labels found.",
                        style: TextStyle(color: Colors.white60),
                      ),
                    );
                  }

                  return Padding(
                    padding: const EdgeInsets.all(16),
                    child: ListView.builder(
                      itemCount: labels.length,
                      itemBuilder: (context, index) {
                        final label = labels[index];
                        final confidence = (label.confidence * 100).clamp(
                          0,
                          100,
                        );
                        return Container(
                          margin: const EdgeInsets.symmetric(vertical: 8),
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(16),
                            color: const Color(0xFF0F2027),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                label.label,
                                style: const TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Stack(
                                children: [
                                  Container(
                                    height: 14,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(10),
                                      color: Colors.white12,
                                    ),
                                  ),
                                  Container(
                                    height: 14,
                                    width:
                                        MediaQuery.of(context).size.width *
                                            (confidence / 100) -
                                        32,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(10),
                                      gradient: LinearGradient(
                                        colors: [
                                          _confidenceColor(label.confidence),
                                          Colors.cyanAccent,
                                        ],
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 6),
                              Text(
                                "Confidence: ${confidence.toStringAsFixed(2)}%",
                                style: const TextStyle(
                                  color: Colors.white60,
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  );
                },
              ),
            ),

            // 🔘 Go to Home Button
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 16),
              child: InkWell(
                onTap: () {
                  Navigator.popUntil(context, (route) => route.isFirst);
                },
                borderRadius: BorderRadius.circular(20),
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 28,
                    vertical: 14,
                  ),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    color: Colors.tealAccent,
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: const [
                      Icon(
                        Icons.home_outlined,
                        color: Colors.black87,
                        size: 22,
                      ),
                      SizedBox(width: 12),
                      Text(
                        'Go to Home',
                        style: TextStyle(
                          color: Colors.black87,
                          fontWeight: FontWeight.w700,
                          fontSize: 16,
                          letterSpacing: 0.8,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            SizedBox(height: 30),
          ],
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
