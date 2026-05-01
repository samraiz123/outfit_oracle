import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../core/constants/gemini_config.dart';
import '../../services/gemini_service.dart';

class SupportChatController extends GetxController {
  final messages =
      <Map<String, dynamic>>[
        {
          'isMe': false,
          'text':
              'Hello! I am the Outfit Oracle AI. How can I help you with your styling today?',
          'time': 'Just now',
        },
      ].obs;

  final isLoading = false.obs;
  final GeminiService _geminiService = GeminiService();

  @override
  void onInit() {
    super.onInit();
  }

  Future<void> sendMessage(String text) async {
    if (text.trim().isEmpty || isLoading.value) return;

    if (GeminiConfig.apiKey.isEmpty) {
      Get.snackbar(
        'API Key Missing',
        'Please provide a Gemini API Key to use the chatbot.',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.redAccent,
        colorText: Colors.white,
      );
      return;
    }

    final userMessage = {'isMe': true, 'text': text, 'time': _getNowString()};
    messages.add(userMessage);

    // Add an empty bot message placeholder
    final botMessageIndex = messages.length;
    messages.add({'isMe': false, 'text': '', 'time': _getNowString()});

    isLoading.value = true;
    String fullResponse = '';

    try {
      final stream = _geminiService.getResponseStream(text);

      bool firstChunk = true;
      await for (final chunk in stream) {
        if (chunk.startsWith('Error:')) {
          messages[botMessageIndex] = {
            'isMe': false,
            'text': 'Oops! I encountered an error. Please try again later.',
            'time': _getNowString(),
          };
          break;
        }

        if (firstChunk) {
          isLoading.value = false; // Hide typing indicator once we get data
          firstChunk = false;
        }

        fullResponse += chunk;
        messages[botMessageIndex] = {
          'isMe': false,
          'text': fullResponse,
          'time': _getNowString(),
        };
        messages.refresh(); // Force GetX to update the list view
      }
    } catch (e) {
      messages[botMessageIndex] = {
        'isMe': false,
        'text': 'Oops! I encountered an error. Please try again later.',
        'time': _getNowString(),
      };
      print('Gemini Service Error: $e');
    } finally {
      isLoading.value = false;
    }
  }

  String _getNowString() {
    final now = DateTime.now();
    return '${now.hour}:${now.minute.toString().padLeft(2, '0')}';
  }
}
