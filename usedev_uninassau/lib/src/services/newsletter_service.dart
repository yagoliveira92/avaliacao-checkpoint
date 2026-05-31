import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

class NewsletterService {
  static const _subscribersKey = 'newsletter_subscribers';

  Future<List<String>> getSubscribers() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_subscribersKey);
    if (raw == null) return [];

    final decoded = json.decode(raw) as List<dynamic>;
    return decoded.map((email) => email as String).toList();
  }

  Future<void> subscribe(String email) async {
    final normalizedEmail = email.trim().toLowerCase();
    final subscribers = await getSubscribers();

    if (subscribers.contains(normalizedEmail)) {
      throw NewsletterException('Este email já está cadastrado na newsletter.');
    }

    subscribers.add(normalizedEmail);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_subscribersKey, json.encode(subscribers));
  }
}

class NewsletterException implements Exception {
  NewsletterException(this.message);

  final String message;

  @override
  String toString() => message;
}
