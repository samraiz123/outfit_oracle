import 'package:google_generative_ai/google_generative_ai.dart';
import '../core/constants/gemini_config.dart';
import 'dart:typed_data';

/// [GeminiService] manages interactions with Google's Gemini AI.
/// It supports multi-turn chat and single-turn image analysis.
class GeminiService {
  late GenerativeModel _model;
  ChatSession? _chat;

  GeminiService() {
    _initModel();
  }

  /// Initializes the Gemini model with system instructions and safety settings.
  /// Initializes the Gemini model with system instructions and safety settings.
  void _initModel() {
    try {
      final apiKey = GeminiConfig.apiKey.trim();
      if (apiKey.isEmpty) {
        print('CRITICAL: Gemini API Key is empty.');
        return;
      }

      final safetySettings = [
        SafetySetting(HarmCategory.harassment, HarmBlockThreshold.none),
        SafetySetting(HarmCategory.hateSpeech, HarmBlockThreshold.none),
        SafetySetting(HarmCategory.sexuallyExplicit, HarmBlockThreshold.none),
        SafetySetting(HarmCategory.dangerousContent, HarmBlockThreshold.none),
      ];

      _model = GenerativeModel(
        model: 'gemini-2.5-flash',
        apiKey: apiKey,
        systemInstruction: Content.system(GeminiConfig.systemInstruction),
        safetySettings: safetySettings,
      );
      
      _chat = _model.startChat();
      print('DEBUG: Gemini Model Initialized for Support Chat.');
    } catch (e) {
      print('CRITICAL: Gemini Init Failed: $e');
    }
  }

  /// Sends a text message and returns a stream of response chunks.
  Stream<String> getResponseStream(String prompt) async* {
    if (_chat == null) {
      yield 'Error: Gemini not initialized. Please check your configuration.';
      return;
    }
    
    try {
      final response = _chat!.sendMessageStream(Content.text(prompt));
      await for (final chunk in response) {
        if (chunk.text != null) {
          yield chunk.text!;
        }
      }
    } catch (e) {
      print('CRITICAL: Gemini Chat Stream Error: $e');
      yield 'Error: $e';
    }
  }

  /// Sends a prompt along with an image to Gemini for one-off analysis.
  Stream<String> getResponseStreamWithImage(String prompt, Uint8List imageBytes) async* {
    try {
      final content = Content.multi([
        TextPart(prompt),
        DataPart('image/jpeg', imageBytes),
      ]);
      
      // Note: generateContentStream is used for one-off image analysis
      final response = _model.generateContentStream([content]);
      await for (final chunk in response) {
        if (chunk.text != null) {
          yield chunk.text!;
        }
      }
    } catch (e) {
      print('CRITICAL: Gemini Image Stream Error: $e');
      yield 'Error: $e';
    }
  }
}
