 import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:geolocator/geolocator.dart';
import '../services/api_service.dart';
import '../models/prediction_result.dart';
import 'result_screen.dart';

class CameraScreen extends StatefulWidget {
  const CameraScreen({super.key});
  @override
  State<CameraScreen> createState() => _CameraScreenState();
}

class _CameraScreenState extends State<CameraScreen> {
  final ImagePicker _picker = ImagePicker();
  bool _loading = false;
  String? _error;

  Future<void> _pickImage(ImageSource source) async {
    setState(() { _loading = true; _error = null; });
    try {
      final XFile? xfile = await _picker.pickImage(
        source: source,
        imageQuality: 90,
        maxWidth: 1024,
        maxHeight: 1024,
      );
      if (xfile == null) { setState(() => _loading = false); return; }
      final File imageFile = File(xfile.path);
      final Position? pos = await _getPosition();
      final result = await ApiService.predictFromFile(
        imageFile: imageFile,
        lat: pos?.latitude,
        lng: pos?.longitude,
      );
      if (!mounted) return;
      await Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => ResultScreen(imageFile: imageFile, result: result),
        ),
      );
    } catch (e) {
      setState(() => _error = e.toString());
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  Future<Position?> _getPosition() async {
    try {
      bool ok = await Geolocator.isLocationServiceEnabled();
      if (!ok) return null;
      LocationPermission perm = await Geolocator.checkPermission();
      if (perm == LocationPermission.denied) {
        perm = await Geolocator.requestPermission();
        if (perm == LocationPermission.denied) return null;
      }
      if (perm == LocationPermission.deniedForever) return null;
      return await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.medium,
          timeLimit: Duration(seconds: 5),
        ),
      );
    } catch (_) { return null; }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0D1F12),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        title: const Text('Détecteur Herbe à poux',
            style: TextStyle(color: Color(0xFFD4F4B0), fontSize: 18)),
      ),
      body: SafeArea(
        child: _loading
            ? const Center(child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircularProgressIndicator(color: Color(0xFF7BC47F)),
                  SizedBox(height: 20),
                  Text('Analyse en cours…',
                      style: TextStyle(color: Color(0xFF7BC47F), fontSize: 16)),
                ]))
            : Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Expanded(
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(color: const Color(0xFF2E5C2E), width: 1.5),
                          color: const Color(0xFF0F2A14),
                        ),
                        child: const Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.eco, size: 80, color: Color(0xFF7BC47F)),
                            SizedBox(height: 16),
                            Text('Ambrosia artemisiifolia',
                                style: TextStyle(color: Color(0xFF7BC47F),
                                    fontSize: 16, fontStyle: FontStyle.italic)),
                            SizedBox(height: 8),
                            Text('Prenez une photo de la plante à identifier',
                                textAlign: TextAlign.center,
                                style: TextStyle(color: Color(0xFF5A8A5E), fontSize: 14)),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),
                    if (_error != null)
                      Container(
                        margin: const EdgeInsets.only(bottom: 16),
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: const Color(0xFF3D1A1A),
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(color: const Color(0xFF8B3A3A)),
                        ),
                        child: Text(_error!,
                            style: const TextStyle(color: Color(0xFFE57373), fontSize: 13)),
                      ),
                    _ActionButton(
                      icon: Icons.camera_alt,
                      label: 'Prendre une photo',
                      primary: true,
                      onTap: () => _pickImage(ImageSource.camera),
                    ),
                    const SizedBox(height: 12),
                    _ActionButton(
                      icon: Icons.photo_library,
                      label: 'Choisir depuis la galerie',
                      primary: false,
                      onTap: () => _pickImage(ImageSource.gallery),
                    ),
                  ],
                ),
              ),
      ),
    );
  }
}

class _ActionButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool primary;
  final VoidCallback onTap;

  const _ActionButton({
    super.key,
    required this.icon,
    required this.label,
    required this.primary,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 20),
        decoration: BoxDecoration(
          color: primary ? const Color(0xFF2E6B30) : Colors.transparent,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: primary ? const Color(0xFF4CAF50) : const Color(0xFF2E5C2E),
            width: 1.5,
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon,
                color: primary ? Colors.white : const Color(0xFF7BC47F), size: 22),
            const SizedBox(width: 12),
            Text(label,
                style: TextStyle(
                  color: primary ? Colors.white : const Color(0xFF7BC47F),
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                )),
          ],
        ),
      ),
    );
  }
}