import 'dart:io';
import 'package:flutter/material.dart';
import '../models/prediction_result.dart';

class ResultScreen extends StatelessWidget {
  final File imageFile;
  final PredictionResult result;

  const ResultScreen({super.key, required this.imageFile, required this.result});

  @override
  Widget build(BuildContext context) {
    final isRagweed   = result.isRagweed;
    final accentColor = isRagweed ? const Color(0xFFE57373) : const Color(0xFF7BC47F);
    final bgColor     = isRagweed ? const Color(0xFF2A0D0D) : const Color(0xFF0D1F12);
    final borderColor = isRagweed ? const Color(0xFF8B3A3A) : const Color(0xFF2E5C2E);

    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, size: 20),
          color: accentColor,
          onPressed: () => Navigator.pop(context),
        ),
        title: Text('Résultat',
            style: TextStyle(color: accentColor, fontSize: 18, fontWeight: FontWeight.w600)),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: Image.file(imageFile, height: 220, fit: BoxFit.cover),
              ),
              const SizedBox(height: 20),
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: isRagweed ? const Color(0xFF3D1A1A) : const Color(0xFF0F2A14),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: borderColor, width: 1.5),
                ),
                child: Column(children: [
                  Icon(
                    isRagweed ? Icons.warning_amber_rounded : Icons.check_circle_outline,
                    size: 56, color: accentColor,
                  ),
                  const SizedBox(height: 12),
                  Text(
                    isRagweed ? 'Herbe à poux détectée' : 'Aucune herbe à poux',
                    style: TextStyle(color: accentColor, fontSize: 22, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  Text('Alerte : ${result.alerte}',
                      style: TextStyle(color: accentColor.withOpacity(0.75), fontSize: 14)),
                ]),
              ),
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: const Color(0xFF0F1A12),
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: const Color(0xFF1E4A22)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('CONFIANCE', style: TextStyle(
                        color: Color(0xFF5A8A5E), fontSize: 12, fontWeight: FontWeight.w600)),
                    const SizedBox(height: 10),
                    Text(result.confidencePercent,
                        style: TextStyle(color: accentColor, fontSize: 28, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 8),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(4),
                      child: LinearProgressIndicator(
                        value: result.confidence,
                        backgroundColor: borderColor.withOpacity(0.3),
                        valueColor: AlwaysStoppedAnimation<Color>(accentColor),
                        minHeight: 8,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              GestureDetector(
                onTap: () => Navigator.pop(context),
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  decoration: BoxDecoration(
                    color: isRagweed ? const Color(0xFF3D1A1A) : const Color(0xFF1A3D1A),
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: borderColor, width: 1.5),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.camera_alt, color: accentColor, size: 20),
                      const SizedBox(width: 10),
                      Text('Nouvelle analyse',
                          style: TextStyle(color: accentColor, fontSize: 16, fontWeight: FontWeight.w600)),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}