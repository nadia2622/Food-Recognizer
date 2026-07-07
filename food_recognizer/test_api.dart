import 'package:http/http.dart' as http;
import 'dart:convert';
import 'lib/models/meal.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:google_generative_ai/google_generative_ai.dart';
import 'lib/models/nutrition.dart';

void main() async {
  await dotenv.load(fileName: ".env");

  String foodName = "Kimchi";

  // Test MealDB
  print("Testing MealDB for \$foodName...");
  try {
    final url = Uri.parse('https://www.themealdb.com/api/json/v1/1/search.php?s=\$foodName');
    final response = await http.get(url);
    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      if (data['meals'] != null && data['meals'].isNotEmpty) {
        Meal meal = Meal.fromJson(data['meals'][0]);
        print("MealDB Success! Found meal: \${meal.strMeal}");
      } else {
        print("MealDB Success but no meals found for \$foodName");
      }
    } else {
      print("MealDB failed with status: \${response.statusCode}");
    }
  } catch (e) {
    print("MealDB error: \$e");
  }

  // Test Gemini
  print("\nTesting Gemini for \$foodName...");
  try {
    final nutritionSchema = Schema.object(
      properties: {
        'calories': Schema.integer(),
        'carbs': Schema.integer(),
        'protein': Schema.integer(),
        'fat': Schema.integer(),
        'fiber': Schema.integer(),
      },
    );

    final model = GenerativeModel(
      model: 'gemini-1.5-flash',
      apiKey: dotenv.env['GEMINI_API_KEY']!,
      systemInstruction: Content.system(
          "Saya adalah suatu mesin yang mampu mengidentifikasi nutrisi atau kandungan gizi pada makanan layaknya uji laboratorium makanan. Hal yang bisa diidentifikasi adalah kalori, karbohidrat, lemak, serat, dan protein pada makanan. Satuan dari indikator tersebut berupa gram."),
      generationConfig: GenerationConfig(
        responseMimeType: 'application/json',
        responseSchema: nutritionSchema,
      ),
    );

    final prompt = 'Nama makanannya adalah \$foodName.';
    final response = await model.generateContent([Content.text(prompt)]);
    final text = response.text;
    print("Gemini raw text: \$text");
    if (text != null && text.isNotEmpty) {
      // clean markdown if any
      String cleanText = text.replaceAll('```json', '').replaceAll('```', '').trim();
      final Map<String, dynamic> jsonMap = jsonDecode(cleanText);
      Nutrition n = Nutrition.fromJson(jsonMap);
      print("Gemini Success! Calories: \${n.calories}");
    }
  } catch (e) {
    print("Gemini error: \$e");
  }
}
