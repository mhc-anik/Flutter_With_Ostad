import 'package:flutter/material.dart';
import 'Support Files/JSON Data.dart';
import 'Support Files/JSON Received.dart';
import 'Support Files/List View UI.dart';

void main() {
  final recipes = parseRecipes(jsonData);

  runApp(MaterialApp(
    debugShowCheckedModeBanner: false,
    home: RecipeListScreen(recipes: recipes),
  ));
}