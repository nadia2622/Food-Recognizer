import 'dart:io';
import 'package:flutter/material.dart';
import '../services/gemini_service.dart';
import '../services/mealdb_service.dart';
import '../models/meal.dart';
import '../models/nutrition.dart';

class DetailPage extends StatefulWidget {
  final String imagePath;
  final String foodName;

  const DetailPage({
    super.key,
    required this.imagePath,
    required this.foodName,
  });

  @override
  State<DetailPage> createState() => _DetailPageState();
}

class _DetailPageState extends State<DetailPage> {
  final GeminiService _geminiService = GeminiService();
  final MealDBService _mealDBService = MealDBService();

  Meal? _mealInfo;
  Nutrition? _nutritionInfo;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _fetchData();
  }

  Future<void> _fetchData() async {
    try {
      final mealFuture = _mealDBService.searchMealByName(widget.foodName);
      final nutritionFuture = _geminiService.getNutritionInfo(widget.foodName);

      final results = await Future.wait([mealFuture, nutritionFuture]);
      
      setState(() {
        _mealInfo = results[0] as Meal?;
        _nutritionInfo = results[1] as Nutrition?;
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _isLoading = false;
      });
      debugPrint("Error fetching detail data: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.foodName),
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Image.file(
                    File(widget.imagePath),
                    width: double.infinity,
                    height: 250,
                    fit: BoxFit.cover,
                  ),
                  Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Nutrition Facts',
                          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                        ),
                        const Divider(),
                        if (_nutritionInfo != null)
                          _buildNutritionInfo(_nutritionInfo!)
                        else
                          const Text("Nutrition info not available"),
                        const SizedBox(height: 20),
                        const Text(
                          'Ingredients (MealDB)',
                          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                        ),
                        const Divider(),
                        if (_mealInfo != null)
                          _buildIngredientsList(_mealInfo!)
                        else
                          const Text("Ingredients not available"),
                        const SizedBox(height: 20),
                        const Text(
                          'Instructions',
                          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                        ),
                        const Divider(),
                        if (_mealInfo != null)
                          Text(_mealInfo!.strInstructions ?? "")
                        else
                          const Text("Instructions not available"),
                      ],
                    ),
                  )
                ],
              ),
            ),
    );
  }

  Widget _buildNutritionInfo(Nutrition nutrition) {
    return Column(
      children: [
        _nutritionRow('Calories', '${nutrition.calories} kcal'),
        _nutritionRow('Carbohydrates', '${nutrition.carbs} g'),
        _nutritionRow('Protein', '${nutrition.protein} g'),
        _nutritionRow('Fat', '${nutrition.fat} g'),
        _nutritionRow('Fiber', '${nutrition.fiber} g'),
      ],
    );
  }

  Widget _nutritionRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(fontWeight: FontWeight.w500)),
          Text(value),
        ],
      ),
    );
  }

  Widget _buildIngredientsList(Meal mealInfo) {
    List<Widget> ingredients = [];
    mealInfo.ingredients.forEach((ingredient, measure) {
      ingredients.add(
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 4.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(ingredient),
              Text(measure),
            ],
          ),
        ),
      );
    });
    return Column(children: ingredients);
  }
}
