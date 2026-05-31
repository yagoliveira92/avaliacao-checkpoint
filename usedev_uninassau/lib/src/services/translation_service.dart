import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:translator/translator.dart';

class TranslationService {
  TranslationService._();

  static final TranslationService instance = TranslationService._();

  final GoogleTranslator _translator = GoogleTranslator();
  final Map<String, String> _cache = {};

  Future<String> translateDescriptionToPtBr(String text) async {
    final original = text.trim();
    if (original.isEmpty) return text;

    final cached = _cache[original];
    if (cached != null) return cached;

    try {
      final result = await _translator.translate(
        original,
        from: 'en',
        to: 'pt',
      );
      if (result.text.trim().isNotEmpty) {
        _cache[original] = result.text;
        return result.text;
      }
    } catch (_) {
      // Tenta serviço alternativo abaixo.
    }

    try {
      final translated = await _translateWithMyMemory(original);
      if (translated != null && translated.trim().isNotEmpty) {
        _cache[original] = translated;
        return translated;
      }
    } catch (_) {
      // Mantém texto original em inglês.
    }

    return text;
  }

  Future<String?> _translateWithMyMemory(String text) async {
    final uri = Uri.parse(
      'https://api.mymemory.translated.net/get',
    ).replace(
      queryParameters: {
        'q': text,
        'langpair': 'en|pt-BR',
      },
    );

    final response = await http.get(uri);
    if (response.statusCode != 200) return null;

    final data = json.decode(response.body) as Map<String, dynamic>;
    final responseData = data['responseData'] as Map<String, dynamic>?;
    return responseData?['translatedText'] as String?;
  }
}
