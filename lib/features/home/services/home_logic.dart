import 'package:flutter/material.dart';
import 'package:nutrition/models/food_model.dart';
import 'package:nutrition/features/history/services/history_service.dart';
import 'package:nutrition/core/services/error_handler.dart';
import 'package:firebase_auth/firebase_auth.dart';

/// Service pour la logique métier de l'écran Home
class HomeLogic {
  static final _historyService = HistoryService();

  // ─────────────────────────────────────────────────────────────────────────
  // Déconnexion
  // ─────────────────────────────────────────────────────────────────────────
  static Future<void> signOut(BuildContext context) async {
    final confirm = await _showConfirmDialog(
      context: context,
      title: 'Log out?',
      content: 'Do you really want to log out?',
      confirmText: 'Log out',
      isDestructive: true,
    );

    if (confirm == true) {
      try {
        await FirebaseAuth.instance.signOut();
      } catch (e) {
        if (context.mounted) {
          ErrorHandler.showErrorSnackBar(context, e);
        }
      }
    }
  }

  // ─────────────────────────────────────────────────────────────────────────
  // Supprimer un aliment
  // ─────────────────────────────────────────────────────────────────────────
  static Future<void> deleteItem(BuildContext context, FoodModel food) async {
    final confirm = await _showConfirmDialog(
      context: context,
      title: 'Delete item?',
      content: 'Do you really want to delete "${food.foodName}" ?',
      confirmText: 'Delete',
      isDestructive: true,
    );

    if (confirm == true) {
      try {
        await _historyService.deleteScan(food.id);
        if (context.mounted) {
          ErrorHandler.showSuccessSnackBar(context, 'Item deleted');
        }
      } catch (e) {
        if (context.mounted) {
          ErrorHandler.showErrorSnackBar(context, e);
        }
      }
    }
  }

  // ─────────────────────────────────────────────────────────────────────────
  // Supprimer tout l'historique
  // ─────────────────────────────────────────────────────────────────────────
  static Future<void> deleteAllItems(BuildContext context, List<FoodModel> items) async {
    final confirm = await _showConfirmDialog(
      context: context,
      title: 'Delete all items?',
      content: 'This action will permanently delete your entire history.',
      confirmText: 'Delete All',
      isDestructive: true,
    );

    if (confirm == true) {
      try {
        for (final item in items) {
          await _historyService.deleteScan(item.id);
        }
        if (context.mounted) {
          ErrorHandler.showSuccessSnackBar(context, 'History deleted');
        }
      } catch (e) {
        if (context.mounted) {
          ErrorHandler.showErrorSnackBar(context, e);
        }
      }
    }
  }

  // ─────────────────────────────────────────────────────────────────────────
  // Dialog utilitaire privée
  // ─────────────────────────────────────────────────────────────────────────
  static Future<bool?> _showConfirmDialog({
    required BuildContext context,
    required String title,
    required String content,
    required String confirmText,
    bool isDestructive = false,
  }) {
    return showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Text(title),
        content: Text(content),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancel', style: TextStyle(color: Colors.grey)),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(ctx, true),
            style: ElevatedButton.styleFrom(
              backgroundColor: isDestructive ? Colors.red : const Color(0xFF1B5E20),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
            ),
            child: Text(
              confirmText,
              style: const TextStyle(color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }
}
