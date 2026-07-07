import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/meal.dart';

class MealDBService {
  static const String _baseUrl = 'https://www.themealdb.com/api/json/v1/1';

  Future<Meal?> searchMealByName(String name) async {
    try {
      final url = Uri.parse('$_baseUrl/search.php?s=$name');
      final response = await http.get(url);

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        if (data['meals'] != null && data['meals'].isNotEmpty) {
          // Return the first match parsed as Meal
          return Meal.fromJson(data['meals'][0]);
        }
      }
      return null;
    } catch (e) {
      print("Error fetching meal: $e");
      return null;
    }
  }
}
