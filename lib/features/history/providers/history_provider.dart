import 'dart:typed_data';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:nutrition/features/history/services/history_service.dart';

/// Notifier pour gérer l'état de sauvegarde avec Riverpod
class HistoryNotifier extends StateNotifier<AsyncValue<void>> {
  final HistoryService _historyService = HistoryService();

  HistoryNotifier() : super(const AsyncValue.data(null));

  /// Sauvegarde un aliment dans l'historique
  Future<void> saveFoodToHistory({
    required String foodName,
    required int calories,
    required String glycemia,
    required List<int> imageBytes,
  }) async {
    state = const AsyncValue.loading();
    
    try {
      await _historyService.saveFoodToHistory(
        foodName: foodName,
        calories: calories,
        glycemia: glycemia,
        imageBytes: Uint8List.fromList(imageBytes),
      );
      state = const AsyncValue.data(null);
    } catch (error, stackTrace) {
      state = AsyncValue.error(error, stackTrace);
    }
  }

  /// Réinitialise l'état après succès
  void reset() {
    state = const AsyncValue.data(null);
  }
}

// Provider pour la sauvegarde
final historySaveProvider = 
    StateNotifierProvider<HistoryNotifier, AsyncValue<void>>(
  (ref) => HistoryNotifier(),
);
