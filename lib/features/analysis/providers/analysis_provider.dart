import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

final analysisProvider = StateProvider<bool>((ref) => false);

class FoodAnalysisService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;
  final userId = FirebaseAuth.instance.currentUser?.uid;

  // Sauvegarder le scan dans l'historique de l'utilisateur
  Future<void> saveAnalysis({
    required String name,
    required int cal,
    required String glycemia,
  }) async {
    if (userId == null) return;
    
    await _db.collection('users').doc(userId).collection('history').add({
      'foodName': name,
      'calories': cal,
      'glycemia': glycemia,
      'timestamp': FieldValue.serverTimestamp(),
    });
  }
}