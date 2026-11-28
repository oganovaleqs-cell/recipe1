import 'package:flutter/material.dart';
import '../models/recipe.dart';
import '../repositories/fake_recipe_repository.dart';

class RecipesScreen extends StatefulWidget {
  const RecipesScreen({super.key});

  @override
  State<RecipesScreen> createState() => _RecipesScreenState();
}

class _RecipesScreenState extends State<RecipesScreen> {
  final FakeRecipeRepository _repository = FakeRecipeRepository();
  late Future<List<Recipe>> _recipesFuture;
  String _selectedDifficulty = 'Բոլորը';

  final List<String> _difficulties = ['Բոլորը', 'Easy', 'Medium'];

  @override
  void initState() {
    super.initState();
    _recipesFuture = _repository.fetchRecipes();
  }

  void _reloadRecipes() {
    setState(() {
      _recipesFuture = _repository.fetchRecipes();
    });
  }

  Future<void> _onRefresh() async {
    final future = _repository.fetchRecipes();
    setState(() {
      _recipesFuture = future;
    });
    await future;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Բաղադրատոմսեր'),
      ),
      body: FutureBuilder<List<Recipe>>(
        future: _recipesFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          if (snapshot.hasError) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Սխալ տեղի ունեցավ․ ${snapshot.error}',
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: _reloadRecipes,
                    child: const Text('Կրկին փորձել'),
                  ),
                ],
              ),
            );
          }

          final recipes = snapshot.data ?? [];

          if (recipes.isEmpty) {
            return const Center(
              child: Text('Բաղադրատոմսեր չկան'),
            );
          }

          final filteredRecipes = _selectedDifficulty == 'Բոլորը'
              ? recipes
              : recipes
                  .where((recipe) => recipe.difficulty == _selectedDifficulty)
                  .toList();

          return Column(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: _difficulties.map((difficulty) {
                    return Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 4),
                      child: ChoiceChip(
                        label: Text(difficulty),
                        selected: _selectedDifficulty == difficulty,
                        onSelected: (selected) {
                          if (selected) {
                            setState(() {
                              _selectedDifficulty = difficulty;
                            });
                          }
                        },
                      ),
                    );
                  }).toList(),
                ),
              ),
              Expanded(
                child: RefreshIndicator(
                  onRefresh: _onRefresh,
                  child: ListView.builder(
                    physics: const AlwaysScrollableScrollPhysics(),
                    itemCount: filteredRecipes.length,
                    itemBuilder: (context, index) {
                      final recipe = filteredRecipes[index];
                      return Card(
                        margin: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                        child: ListTile(
                          title: Text(recipe.name),
                          subtitle: Text(
                            '${recipe.cuisine} • ${recipe.cookTimeMinutes} րոպե',
                          ),
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Icon(Icons.star, color: Colors.amber, size: 20),
                              const SizedBox(width: 4),
                              Text('${recipe.rating}'),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}