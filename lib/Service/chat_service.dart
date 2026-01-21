import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

class ChatMessage {
  final String role; // 'user' or 'assistant'
  final String content;
  final DateTime timestamp;

  ChatMessage({required this.role, required this.content, DateTime? timestamp})
    : timestamp = timestamp ?? DateTime.now();

  Map<String, dynamic> toJson() => {'role': role, 'content': content};
}

class ChatGPTService {
  // Free API endpoint - using a free proxy service
  // For production, use your own OpenAI API key
  static const String _apiUrl = 'https://api.openai.com/v1/chat/completions';

  // You can get your API key from https://platform.openai.com/api-keys
  // For demo purposes, we'll use a simulated response if no key is provided
  final String? _apiKey;

  ChatGPTService({String? apiKey}) : _apiKey = apiKey;

  Future<String> sendMessage(List<ChatMessage> messages) async {
    // If no API key, return a simulated response
    if (_apiKey == null || _apiKey.isEmpty) {
      return _getSimulatedResponse(messages.last.content);
    }

    try {
      final response = await http.post(
        Uri.parse(_apiUrl),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $_apiKey',
        },
        body: jsonEncode({
          'model': 'gpt-3.5-turbo',
          'messages': [
            {
              'role': 'system',
              'content':
                  'تۆ یاریدەدەری کوردی یت. بە زمانی کوردی سۆرانی وەڵام بدەوە. ناوت "یاری" یە.',
            },
            ...messages.map((m) => m.toJson()),
          ],
          'max_tokens': 500,
          'temperature': 0.7,
        }),
      );

      if (response.statusCode == 200) {
        final json = jsonDecode(response.body);
        return json['choices'][0]['message']['content'];
      } else {
        if (kDebugMode) {
          print('ChatGPT API Error: ${response.statusCode}');
        }
        return _getSimulatedResponse(messages.last.content);
      }
    } catch (e) {
      if (kDebugMode) {
        print('ChatGPT Error: $e');
      }
      return _getSimulatedResponse(messages.last.content);
    }
  }

  // Simulated responses for demo without API key
  String _getSimulatedResponse(String userMessage) {
    final lowerMessage = userMessage.toLowerCase();

    if (lowerMessage.contains('سڵاو') || lowerMessage.contains('سلاو')) {
      return 'سڵاو! من یاری م، چۆنم یارمەتیت بدەم؟ 😊';
    } else if (lowerMessage.contains('ناوت')) {
      return 'ناوم یاری یە، من یاریدەدەرێکی هوشمەندم بۆ یارمەتیدانت! 🤖';
    } else if (lowerMessage.contains('چۆنی') ||
        lowerMessage.contains('چۆنیت')) {
      return 'زۆر باشم سوپاس! تۆ چۆنیت؟ 😄';
    } else if (lowerMessage.contains('نرخ') || lowerMessage.contains('دۆلار')) {
      return 'بۆ بینینی نرخی دراو، تکایە بچۆ بەشی "دراو" لە ئەپەکە. لەوێ دەتوانیت نرخی هەموو دراوەکان ببینیت! 💰';
    } else if (lowerMessage.contains('کەش') || lowerMessage.contains('هەوا')) {
      return 'بۆ بینینی کەش و هەوا، تکایە بچۆ بەشی "کەش و هەوا" لە ئەپەکە. لەوێ دەتوانیت کەش و هەوای هەموو شارەکانی کوردستان ببینیت! 🌤️';
    } else if (lowerMessage.contains('سوپاس') ||
        lowerMessage.contains('زۆر باش')) {
      return 'سەرچاوت! هەمیشە ئامادەم بۆ یارمەتیدانت. 🙏';
    } else if (lowerMessage.contains('خوا حافیز') ||
        lowerMessage.contains('بەخێر')) {
      return 'خوات لەگەڵ! بەهیوای دیدارێکی تر. 👋';
    } else {
      return 'سوپاس بۆ پەیامەکەت! من یاریدەدەرێکم و دەتوانم لە بابەتە جۆراوجۆرەکان یارمەتیت بدەم. پرسیارت هەیە؟ 🤔';
    }
  }
}
