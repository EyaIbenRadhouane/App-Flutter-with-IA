import 'dart:convert';
import 'dart:typed_data';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;
import 'tflite_service.dart';

final aiServiceProvider = Provider((ref) => AIService());

class AIService {
  static const _apiKey  = 'YOUR_API_KEY_HERE';
  static const _model   = 'google/gemini-3.1-flash-lite';
  static const _endpoint = 'https://openrouter.ai/api/v1/chat/completions';

  final _tflite = TFLiteService();

  Future<Map<String, dynamic>> analyzeAndSave(
      Uint8List bytes, String userId) async {

    final String mimeType    = _detectMimeType(bytes);
    final String base64Image = base64Encode(bytes);

    try {
      final requestBody = jsonEncode({
        'model': _model,
        'messages': [
          {
            'role': 'user',
            'content': [
              {
                'type': 'text',
                'text':
                    'Tu es un nutritionniste expert. '
                    'Analyse précisément cet aliment sur la photo. '
                    'Retourne UNIQUEMENT ce JSON, sans texte avant ni après, '
                    'sans backticks, sans le mot json :\n'
                    '{"foodName":"nom exact en français","calories":150,"glycemia":"Bas"}\n\n'
                    'Règles glycémie OBLIGATOIRES :\n'
                    '  Bas    = indice glycémique < 55\n'
                    '  Modéré = indice glycémique 55 à 70\n'
                    '  Élevé  = indice glycémique > 70\n\n'
                    'Si tu ne reconnais pas l\'aliment :\n'
                    '{"foodName":"Aliment non identifié","calories":0,"glycemia":"Bas"}',
              },
              {
                'type': 'image_url',
                'image_url': {
                  'url': 'data:$mimeType;base64,$base64Image',
                },
              },
            ],
          }
        ],
        'max_tokens': 200,
        'temperature': 0.1,
      });

      final response = await http
          .post(
            Uri.parse(_endpoint),
            headers: {
              'Content-Type'  : 'application/json',
              'Authorization' : 'Bearer $_apiKey',
              'HTTP-Referer'  : 'https://nutrivision.app',
              'X-Title'       : 'NutriVision',
            },
            body: requestBody,
          )
          .timeout(const Duration(seconds: 40));

      if (response.statusCode != 200) {
        Map<String, dynamic> errJson = {};
        try { errJson = jsonDecode(response.body) as Map<String, dynamic>; } catch (_) {}
        final errMsg = (errJson['error'] as Map?)?['message'] ?? 'Erreur HTTP ${response.statusCode}';
        return _errorResult('Erreur API: $errMsg');
      }

      final jsonBody = jsonDecode(response.body) as Map<String, dynamic>;
      final choices  = jsonBody['choices'] as List?;

      if (choices == null || choices.isEmpty) return _errorResult('Réponse vide du modèle');

      final rawText = choices[0]['message']?['content'] as String? ?? '';
      if (rawText.trim().isEmpty) return _errorResult('Contenu vide — réessayez');

      // ✅ On retourne seulement le résultat — PAS de sauvegarde ici
      return _parseJson(rawText);

    } on http.ClientException {
      return _errorResult('Pas de connexion internet');

    } catch (e) {
      return await _runLocalInference(bytes);
    }
  }

  // ── Fallback TFLite ────────────────────────────────────────────────────────
  Future<Map<String, dynamic>> _runLocalInference(Uint8List bytes) async {
    try {
      // ✅ Pas de sauvegarde ici non plus
      return await _tflite.runInference(bytes);
    } catch (e) {
      return _errorResult('TFLite: $e');
    }
  }

  // ── Parsing JSON ───────────────────────────────────────────────────────────
  Map<String, dynamic> _parseJson(String text) {
    try {
      final match = RegExp(r'\{[^{}]*\}', dotAll: true).firstMatch(text);
      String clean;
      if (match != null) {
        clean = match.group(0)!;
      } else {
        clean = text.replaceAll(RegExp(r'```json?'), '').replaceAll('```', '').trim();
      }
      if (clean.isEmpty) throw Exception('Aucun JSON trouvé');

      final parsed   = jsonDecode(clean) as Map<String, dynamic>;
      final foodName = (parsed['foodName'] ?? parsed['food_name'] ?? parsed['name'] ?? 'Inconnu').toString().trim();
      final glycemia = _normalizeGlycemia((parsed['glycemia'] ?? parsed['glycemicIndex'] ?? 'Bas').toString());

      return {
        'foodName': foodName.isEmpty ? 'Inconnu' : foodName,
        'calories': _toInt(parsed['calories'] ?? parsed['kcal'] ?? 0),
        'glycemia': glycemia,
      };
    } catch (e) {
      return _errorResult('Réponse illisible du modèle');
    }
  }

  // ── Utilitaires ────────────────────────────────────────────────────────────
  String _detectMimeType(Uint8List bytes) {
    if (bytes.length >= 2 && bytes[0] == 0xFF && bytes[1] == 0xD8) return 'image/jpeg';
    if (bytes.length >= 4 && bytes[0] == 0x89 && bytes[1] == 0x50) return 'image/png';
    return 'image/jpeg';
  }

  String _normalizeGlycemia(String raw) {
    final lower = raw.toLowerCase().trim();
    if (lower.contains('lev') || lower.contains('éle') || lower.contains('haut') || lower.contains('high')) return 'Élevé';
    if (lower.contains('mod') || lower.contains('moyen') || lower.contains('medium')) return 'Modéré';
    if (lower.contains('bas') || lower.contains('low') || lower.contains('faible')) return 'Bas';
    return raw.trim().isEmpty ? 'Bas' : raw.trim();
  }

  int _toInt(dynamic v) {
    if (v is int) return v;
    if (v is double) return v.toInt();
    if (v is String) return int.tryParse(v.replaceAll(RegExp(r'[^0-9]'), '')) ?? 0;
    return 0;
  }

  Map<String, dynamic> _errorResult(String reason) => {
    'foodName': 'Analyse indisponible',
    'calories': 0,
    'glycemia': 'Inconnu',
    'error'   : reason,
  };
}