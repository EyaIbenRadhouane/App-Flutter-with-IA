import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:nutrition/core/services/error_handler.dart';
import 'package:nutrition/features/history/providers/history_provider.dart';

class ResultScreen extends ConsumerWidget {
  final Map<String, dynamic> data;
  final Uint8List imageBytes;
  final String userId;

  const ResultScreen({
    super.key,
    required this.data,
    required this.imageBytes,
    required this.userId,
  });

  // ── Sauvegarde dans history (via Riverpod) ────────────────────────────────
  Future<void> _saveToHistory(WidgetRef ref, BuildContext context) async {
    try {
      final notifier = ref.read(historySaveProvider.notifier);
      
      await notifier.saveFoodToHistory(
        foodName: data['foodName'] ?? 'Inconnu',
        calories: _parseCalories(data['calories']),
        glycemia: data['glycemia'] ?? 'Bas',
        imageBytes: imageBytes.toList(),
      );

      if (context.mounted) {
        ErrorHandler.showSuccessSnackBar(
          context,
          'Résultat sauvegardé avec succès !',
        );
        
        // Attend un peu puis revient à l'écran précédent
        await Future.delayed(const Duration(seconds: 1));
        if (context.mounted) Navigator.pop(context);
      }
    } catch (error) {
      if (context.mounted) {
        ErrorHandler.showErrorSnackBar(context, error);
      }
    }
  }

  /// Parse les calories pour s'assurer que c'est un entier
  int _parseCalories(dynamic calValue) {
    if (calValue is int) return calValue;
    if (calValue is double) return calValue.toInt();
    if (calValue is String) return int.tryParse(calValue) ?? 0;
    return 0;
  }


  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final String name = data['foodName'] ?? 'Aliment inconnu';
    final int cal = _parseCalories(data['calories']);
    final String gly = data['glycemia'] ?? 'Bas';
    final String? errorMsg = data['error'] as String?;

    // Observe l'état de sauvegarde
    final saveState = ref.watch(historySaveProvider);

    return Scaffold(
      backgroundColor: const Color(0xFFF1F8E9),
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 300,
            pinned: true,
            backgroundColor: const Color(0xFF2E7D32),
            flexibleSpace: FlexibleSpaceBar(
              background: Stack(
                fit: StackFit.expand,
                children: [
                  Image.memory(imageBytes, fit: BoxFit.cover),
                  Container(
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [Colors.transparent, Colors.black54],
                      ),
                    ),
                  ),
                ],
              ),
              title: Text(
                name,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                  shadows: [Shadow(color: Colors.black, blurRadius: 4)],
                ),
              ),
              titlePadding: const EdgeInsets.only(left: 16, bottom: 16),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (errorMsg != null && errorMsg.isNotEmpty)
                    _buildErrorBanner(errorMsg),
                  _buildInfoCard(
                    icon: Icons.local_fire_department,
                    iconColor: Colors.orange,
                    label: 'Calories',
                    value: '$cal kcal',
                    subtitle: 'pour 100g',
                  ),
                  const SizedBox(height: 16),
                  _buildGlycemiaIndicator(gly),
                  const SizedBox(height: 32),

                  // ── Bouton SAVE ────────────────────────────────────────────
                  SizedBox(
                    width: double.infinity,
                    height: 56,
                    child: saveState.when(
                      data: (_) => ElevatedButton.icon(
                        onPressed: () => _saveToHistory(ref, context),
                        icon: const Icon(Icons.save_alt_rounded),
                        label: const Text(
                          'Sauvegarder',
                          style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF2E7D32),
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                          elevation: 3,
                        ),
                      ),
                      loading: () => ElevatedButton.icon(
                        onPressed: null,
                        icon: const SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(
                            color: Colors.white,
                            strokeWidth: 2,
                          ),
                        ),
                        label: const Text('Sauvegarde...'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.grey.shade400,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                      ),
                      error: (error, _) => ElevatedButton.icon(
                        onPressed: () => _saveToHistory(ref, context),
                        icon: const Icon(Icons.refresh),
                        label: const Text('Réessayer'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.red.shade600,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: OutlinedButton.icon(
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(Icons.camera_alt),
                      label: const Text('Scanner un autre aliment'),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: const Color(0xFF2E7D32),
                        side: const BorderSide(color: Color(0xFF2E7D32)),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ── Widgets helper — inchangés ─────────────────────────────────────────────
  Widget _buildInfoCard({required IconData icon, required Color iconColor,
      required String label, required String value, required String subtitle}) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white, borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.06), blurRadius: 10, offset: const Offset(0, 4))],
      ),
      child: Row(children: [
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(color: iconColor.withOpacity(0.1), borderRadius: BorderRadius.circular(12)),
          child: Icon(icon, color: iconColor, size: 28),
        ),
        const SizedBox(width: 16),
        Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(label, style: const TextStyle(color: Colors.grey, fontSize: 13)),
          Text(value, style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold, color: Color(0xFF2E7D32))),
          Text(subtitle, style: const TextStyle(color: Colors.grey, fontSize: 12)),
        ]),
      ]),
    );
  }

  Widget _buildGlycemiaIndicator(String level) {
    late Color color; late IconData icon; late String label; late String description;
    switch (level) {
      case 'Élevé':
        color = Colors.red; icon = Icons.arrow_upward_rounded;
        label = 'Élevé'; description = 'Indice glycémique > 70 — consommer avec modération'; break;
      case 'Modéré':
        color = Colors.orange; icon = Icons.remove_rounded;
        label = 'Modéré'; description = 'Indice glycémique 55–70 — consommation raisonnable'; break;
      default:
        color = level == 'Inconnu' ? Colors.grey : Colors.green;
        icon  = level == 'Inconnu' ? Icons.help_outline : Icons.arrow_downward_rounded;
        label = level == 'Inconnu' ? 'Inconnu' : 'Bas';
        description = level == 'Inconnu'
            ? 'Impossible de déterminer l\'indice glycémique'
            : 'Indice glycémique < 55 — favorable pour la glycémie';
    }
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: color.withOpacity(0.08), borderRadius: BorderRadius.circular(16),
        border: Border.all(color: color.withOpacity(0.4)),
      ),
      child: Row(children: [
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(color: color.withOpacity(0.15), borderRadius: BorderRadius.circular(12)),
          child: Icon(icon, color: color, size: 28),
        ),
        const SizedBox(width: 16),
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const Text('Indice glycémique', style: TextStyle(color: Colors.grey, fontSize: 13)),
          Text(label, style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: color)),
          const SizedBox(height: 4),
          Text(description, style: TextStyle(color: color.withOpacity(0.8), fontSize: 12)),
        ])),
      ]),
    );
  }

  Widget _buildErrorBanner(String message) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.red.shade50, borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.red.shade300),
      ),
      child: Row(children: [
        Icon(Icons.warning_amber_rounded, color: Colors.red.shade700, size: 20),
        const SizedBox(width: 8),
        Expanded(child: Text(message, style: TextStyle(color: Colors.red.shade900, fontSize: 12))),
      ]),
    );
  }
}