import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:nutrition/models/food_model.dart';

class HistoryService {
  final _db   = FirebaseFirestore.instance;
  final _auth = FirebaseAuth.instance;

  /// Récupère l'historique en temps réel avec gestion d'erreurs
  Stream<List<FoodModel>> getHistory() {
    final uid = _auth.currentUser?.uid;
    if (uid == null) {
      return Stream.error(Exception('Utilisateur non authentifié'));
    }

    return _db
        .collection('users')
        .doc(uid)
        .collection('history')
        .orderBy('timestamp', descending: true)
        .snapshots()
        .map((snap) {
          try {
            return snap.docs
                .map((doc) => FoodModel.fromFirestore(doc))
                .toList();
          } catch (e) {
            throw Exception('Erreur lors du chargement : $e');
          }
        })
        .handleError((error) {
          // Gestion des erreurs Firestore
          if (error.toString().contains('permission-denied')) {
            throw Exception('Accès refusé à l\'historique');
          } else if (error.toString().contains('PERMISSION_DENIED')) {
            throw Exception('Vous n\'avez pas les droits d\'accès');
          } else if (error.toString().contains('NETWORK')) {
            throw Exception('Erreur réseau - Vérifiez votre connexion');
          }
          throw error;
        });
  }

  /// Sauvegarde un aliment dans l'historique avec gestion d'erreurs
  Future<void> saveFoodToHistory({
    required String foodName,
    required int calories,
    required String glycemia,
    required Uint8List imageBytes,
  }) async {
    final uid = _auth.currentUser?.uid;
    if (uid == null) {
      throw Exception('Utilisateur non authentifié');
    }

    try {
      final String imageBase64 = base64Encode(imageBytes);

      await _db
          .collection('users')
          .doc(uid)
          .collection('history')
          .add({
        'foodName': foodName,
        'calories': calories,
        'glycemia': glycemia,
        'imageBase64': imageBase64,
        'timestamp': FieldValue.serverTimestamp(),
      }).timeout(
        const Duration(seconds: 10),
        onTimeout: () => throw TimeoutException('La sauvegarde a pris trop de temps'),
      );
    } on FirebaseException catch (e) {
      if (e.code == 'permission-denied') {
        throw Exception('Vous n\'avez pas les droits pour sauvegarder');
      } else if (e.code == 'unauthenticated') {
        throw Exception('Veuillez vous reconnecter');
      }
      throw Exception('Erreur Firestore: ${e.message}');
    } on TimeoutException {
      throw Exception('La connexion est trop lente - Réessayez');
    } catch (e) {
      throw Exception('Erreur sauvegarde : $e');
    }
  }

  /// Supprime un élément de l'historique
  Future<void> deleteScan(String docId) async {
    final uid = _auth.currentUser?.uid;
    if (uid == null) {
      throw Exception('Utilisateur non authentifié');
    }

    try {
      await _db
          .collection('users')
          .doc(uid)
          .collection('history')
          .doc(docId)
          .delete()
          .timeout(
            const Duration(seconds: 10),
            onTimeout: () => throw TimeoutException('La suppression a pris trop de temps'),
          );
    } on FirebaseException catch (e) {
      throw Exception('Erreur suppression: ${e.message}');
    } on TimeoutException {
      throw Exception('La connexion est trop lente');
    } catch (e) {
      throw Exception('Erreur: $e');
    }
  }

  /// Supprime tout l'historique
  Future<void> deleteAllScans() async {
    final uid = _auth.currentUser?.uid;
    if (uid == null) {
      throw Exception('Utilisateur non authentifié');
    }

    try {
      final docs = await _db
          .collection('users')
          .doc(uid)
          .collection('history')
          .get();

      final batch = _db.batch();
      for (var doc in docs.docs) {
        batch.delete(doc.reference);
      }

      await batch.commit().timeout(
            const Duration(seconds: 15),
            onTimeout: () => throw TimeoutException('Suppression trop lente'),
          );
    } catch (e) {
      throw Exception('Erreur suppression historique: $e');
    }
  }

  /// Récupère les statistiques de l'historique
  Future<Map<String, dynamic>> getStatistics() async {
    final uid = _auth.currentUser?.uid;
    if (uid == null) {
      throw Exception('Utilisateur non authentifié');
    }

    try {
      final docs = await _db
          .collection('users')
          .doc(uid)
          .collection('history')
          .get();

      int totalCalories = 0;
      int foodCount = 0;

      for (var doc in docs.docs) {
        final data = doc.data();
        totalCalories += (data['calories'] as int?) ?? 0;
        foodCount++;
      }

      return {
        'totalCalories': totalCalories,
        'foodCount': foodCount,
        'averageCalories': foodCount > 0 ? totalCalories ~/ foodCount : 0,
      };
    } catch (e) {
      throw Exception('Erreur statistiques: $e');
    }
  }
}