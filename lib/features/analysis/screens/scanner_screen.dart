import 'dart:io';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:nutrition/core/ai_service.dart';
import 'result_screen.dart';

class ScannerPage extends ConsumerStatefulWidget {
  const ScannerPage({super.key});

  @override
  ConsumerState<ScannerPage> createState() => _ScannerPageState();
}

class _ScannerPageState extends ConsumerState<ScannerPage> {
  final ImagePicker _picker = ImagePicker();
  bool _isLoading = false;

  Future<void> _startCapture() async {
    final XFile? photo =
        await _picker.pickImage(source: ImageSource.camera);

    if (photo == null) return;

    setState(() => _isLoading = true);

    try {
      final Uint8List bytes = await File(photo.path).readAsBytes();

      final String? userId = FirebaseAuth.instance.currentUser?.uid;
      if (userId == null) throw "Veuillez vous connecter pour continuer.";

      final Map<String, dynamic> result =
          await ref.read(aiServiceProvider).analyzeAndSave(bytes, userId);

      if (mounted) {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => ResultScreen(
              data: result,
              imageBytes: bytes,
              userId: userId, // ✅ Ajouté
            ),
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text("Erreur d'analyse : ${e.toString()}"),
            backgroundColor: Colors.red,
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Container(color: Colors.black),

          if (_isLoading)
            const Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  CircularProgressIndicator(color: Color(0xFFD9F99D)),
                  SizedBox(height: 20),
                  Text(
                    "Inspecting...",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),

          // Cadre de focus
          Center(
            child: Container(
              width: 250,
              height: 250,
              decoration: BoxDecoration(
                border: Border.all(
                    color: Colors.white.withOpacity(0.5), width: 2),
                borderRadius: BorderRadius.circular(40),
              ),
            ),
          ),

          // Bouton caméra
          Positioned(
            bottom: 40,
            right: 30,
            child: FloatingActionButton.large(
              onPressed: _isLoading ? null : _startCapture,
              backgroundColor: const Color(0xFF1B5E20),
              child: const Icon(Icons.camera_alt,
                  color: Colors.white, size: 40),
            ),
          ),
        ],
      ),
    );
  }
}