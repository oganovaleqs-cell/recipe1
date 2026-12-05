import 'package:flutter/material.dart';
import '../repositories/recipe_repository.dart';
import '../models/recipe.dart';
import '../widgets/error_view.dart';

class RecipeDetailsScreen extends StatefulWidget {
  final int id;
  final RecipeRepository repository;

  const RecipeDetailsScreen({
    super.key,
    required this.id,
    required this.repository,
  });

  @override
  State<RecipeDetailsScreen> createState() => _RecipeDetailsScreenState();
}

class _RecipeDetailsScreenState extends State<RecipeDetailsScreen> {
  late Future<Recipe> _recipeFuture;

  @override
  void initState() {
    super.initState();
    _recipeFuture = widget.repository.fetchRecipeById(widget.id);
  }

  void _retry() {
    setState(() {
      _recipeFuture = widget.repository.fetchRecipeById(widget.id);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Մանրամասներ')),
      body: FutureBuilder<Recipe>(
        future: _recipeFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return ErrorView(
              message: snapshot.error.toString(),
              onRetry: _retry,
            );
          }

          final recipe = snapshot.data;
          if (recipe == null) {
            return const Center(child: Text('Ոչինչ չի գտնվել'));
          }

          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              if (recipe.image.isNotEmpty)
                Image(
                  image: NetworkImage(recipe.image),
                  height: 220,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              const SizedBox(height: 16),
              Text(
                recipe.name,
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              const SizedBox(height: 8),
              Text('⭐ ${recipe.rating}'),
              const SizedBox(height: 16),
              const Text(
                'Բաղադրիչներ',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              ...recipe.ingredients.map(
                (item) => Padding(
                  padding: const EdgeInsets.symmetric(vertical: 2),
                  child: Text('• $item'),
                ),
              ),
              const SizedBox(height: 16),
              const Text(
                'Պատրաստման քայլեր',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              ...List.generate(
                recipe.instructions.length,
                (index) => Padding(
                  padding: const EdgeInsets.symmetric(vertical: 4),
                  child: Text('${index + 1}. ${recipe.instructions[index]}'),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}