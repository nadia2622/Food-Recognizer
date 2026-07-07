import 'dart:convert';
import 'package:google_generative_ai/google_generative_ai.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import '../models/nutrition.dart';

class GeminiService {
  late final GenerativeModel _model;

  GeminiService() {
    final apiKey = dotenv.env['GEMINI_API_KEY'];
    if (apiKey == null) {
      throw Exception("Gemini API key not found in .env");
    }
    
    final nutritionSchema = Schema.object(
      properties: {
        'calories': Schema.integer(),
        'carbs': Schema.integer(),
        'protein': Schema.integer(),
        'fat': Schema.integer(),
        'fiber': Schema.integer(),
      },
    );

    _model = GenerativeModel(
      model: 'gemini-1.5-flash',
      apiKey: apiKey,
      systemInstruction: Content.system(
          "Saya adalah suatu mesin yang mampu mengidentifikasi nutrisi atau kandungan gizi pada makanan layaknya uji laboratorium makanan. Hal yang bisa diidentifikasi adalah kalori, karbohidrat, lemak, serat, dan protein pada makanan. Satuan dari indikator tersebut berupa gram."),
      generationConfig: GenerationConfig(
        responseMimeType: 'application/json',
        responseSchema: nutritionSchema,
      ),
    );
  }

  Future<Nutrition?> getNutritionInfo(String foodName) async {
    final prompt = 'Nama makanannya adalah $foodName.';
    try {
      final response = await _model.generateContent([Content.text(prompt)]);
      final text = response.text;
      
      if (text != null && text.isNotEmpty) {
        String cleanText = text.replaceAll(RegExp(r'```(?:json)?'), '').trim();
        final Map<String, dynamic> jsonMap = jsonDecode(cleanText);
        return Nutrition.fromJson(jsonMap);
      }
      return null;
    } catch (e) {
      print("Error fetching nutrition: $e");
      return null;
    }
  }
}
