import 'dart:convert';
import 'Recipe Model.dart';


List<Recipe> parseRecipes(String jsonString) {
  final data = jsonDecode(jsonString);
  final List<dynamic> recipesJson = data['recipes'];
  return recipesJson.map((json) => Recipe.fromJson(json)).toList();
}