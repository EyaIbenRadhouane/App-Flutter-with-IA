import 'package:flutter/material.dart';

/// Service centralisé pour la gestion des erreurs
class ErrorHandler {
  static String getErrorMessage(dynamic error) {
    if (error is Exception) {
      final msg = error.toString();
      
      // Firebase Auth errors
      if (msg.contains('user-not-found')) return 'Utilisateur non trouvé';
      if (msg.contains('wrong-password')) return 'Mot de passe incorrect';
      if (msg.contains('email-already-in-use')) return 'Email déjà utilisé';
      if (msg.contains('invalid-email')) return 'Email invalide';
      if (msg.contains('weak-password')) return 'Mot de passe trop faible';
      if (msg.contains('network')) return 'Erreur réseau - Vérifiez votre connexion';
      if (msg.contains('timeout')) return 'Délai d\'attente dépassé - Réessayez';
      
      // Firestore errors
      if (msg.contains('permission-denied')) return 'Accès refusé';
      if (msg.contains('not-found')) return 'Document non trouvé';
      if (msg.contains('unavailable')) return 'Service indisponible';
      
      return msg.replaceFirst('Exception: ', '');
    }
    
    return error.toString();
  }

  static void showErrorSnackBar(BuildContext context, dynamic error) {
    final message = getErrorMessage(error);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            const Icon(Icons.error_outline, color: Colors.white),
            const SizedBox(width: 12),
            Expanded(child: Text(message)),
          ],
        ),
        backgroundColor: Colors.red.shade600,
        duration: const Duration(seconds: 3),
        action: SnackBarAction(
          label: 'Fermer',
          textColor: Colors.white,
          onPressed: () => ScaffoldMessenger.of(context).hideCurrentSnackBar(),
        ),
      ),
    );
  }

  static void showSuccessSnackBar(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            const Icon(Icons.check_circle, color: Colors.white),
            const SizedBox(width: 12),
            Expanded(child: Text(message)),
          ],
        ),
        backgroundColor: Colors.green.shade600,
        duration: const Duration(seconds: 2),
      ),
    );
  }

  static void showWarningSnackBar(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            const Icon(Icons.warning_amber, color: Colors.white),
            const SizedBox(width: 12),
            Expanded(child: Text(message)),
          ],
        ),
        backgroundColor: Colors.orange.shade600,
        duration: const Duration(seconds: 2),
      ),
    );
  }
}
