import 'dart:math';
import '../models/recipe.dart';

class FakeRecipeRepository {
  Future<List<Recipe>> fetchRecipes() async {
    await Future.delayed(const Duration(seconds: 2));

    if (Random().nextInt(3) == 0) {
      throw Exception('Չհաջողվեց բեռնել բաղադրատոմսերը');
    }

    return mockRecipes;
  }
}