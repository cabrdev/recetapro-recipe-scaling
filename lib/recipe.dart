/// A fully costed ingredient for the original batch.
final class Ingredient {
  const Ingredient({
    required this.name,
    required this.quantity,
    required this.unit,
    required this.batchCostCentavos,
  });

  final String name;
  final int quantity;
  final String unit;
  final int batchCostCentavos;
}

final class Recipe {
  Recipe({required this.servings, required List<Ingredient> ingredients})
    : ingredients = List.unmodifiable(ingredients) {
    RangeError.checkValueInInterval(servings, 1, 99, 'servings');
    if (ingredients.isEmpty ||
        ingredients.any(
          (item) =>
              item.quantity < 1 ||
              item.quantity > 1000000 ||
              item.batchCostCentavos < 0 ||
              item.batchCostCentavos > 100000000,
        )) {
      throw ArgumentError.value(ingredients, 'ingredients', 'Invalid recipe');
    }
  }

  final int servings;
  final List<Ingredient> ingredients;

  int get batchCostCentavos =>
      ingredients.fold(0, (sum, item) => sum + item.batchCostCentavos);

  ScaledRecipe scaleTo(int targetServings) {
    RangeError.checkValueInInterval(targetServings, 1, 99, 'targetServings');
    return ScaledRecipe._(this, targetServings);
  }
}

/// Keep the original batch as the source of truth. Round only for display.
final class ScaledRecipe {
  const ScaledRecipe._(this.recipe, this.servings);

  final Recipe recipe;
  final int servings;

  int get displayedBatchCostCentavos =>
      _roundRatio(recipe.batchCostCentavos * servings, recipe.servings);

  // The target serving count cancels out of this calculation. In particular,
  // don't divide a rounded scaled total by the target count.
  int get displayedCostPerServingCentavos =>
      _roundRatio(recipe.batchCostCentavos, recipe.servings);

  String displayedQuantity(Ingredient ingredient) {
    final tenths = _roundRatio(
      ingredient.quantity * servings * 10,
      recipe.servings,
    );
    final whole = tenths ~/ 10;
    final fraction = tenths % 10;
    return fraction == 0 ? '$whole' : '$whole.$fraction';
  }
}

// Round a nonnegative rational value half up, using only integer arithmetic.
int _roundRatio(int numerator, int denominator) =>
    (numerator + denominator ~/ 2) ~/ denominator;

String formatCurrency(int centavos) =>
    'RD\$${centavos ~/ 100}.${(centavos % 100).toString().padLeft(2, '0')}';

final sampleRecipe = Recipe(
  servings: 4,
  ingredients: const [
    Ingredient(
      name: 'Green plantains',
      quantity: 4,
      unit: 'pcs',
      batchCostCentavos: 10000,
    ),
    Ingredient(name: 'Butter', quantity: 30, unit: 'g', batchCostCentavos: 840),
    Ingredient(
      name: 'Water',
      quantity: 500,
      unit: 'mL',
      batchCostCentavos: 3100,
    ),
    Ingredient(name: 'Salt', quantity: 5, unit: 'g', batchCostCentavos: 31),
  ],
);
