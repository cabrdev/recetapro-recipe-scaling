import 'package:flutter_test/flutter_test.dart';
import 'package:recetapro_scaling_demo/recipe.dart';

void main() {
  test(
    'doubling changes quantities and total but not the cost per serving',
    () {
      final base = sampleRecipe.scaleTo(4);
      final doubled = sampleRecipe.scaleTo(8);
      expect(base.displayedBatchCostCentavos, 13971);
      expect(doubled.displayedBatchCostCentavos, 27942);
      expect(base.displayedCostPerServingCentavos, 3493);
      expect(doubled.displayedCostPerServingCentavos, 3493);
      expect(doubled.displayedQuantity(sampleRecipe.ingredients[1]), '60');
    },
  );

  test('a fractional scale rounds only at the display boundary', () {
    final one = sampleRecipe.scaleTo(1);
    final three = sampleRecipe.scaleTo(3);
    expect(one.displayedBatchCostCentavos, 3493);
    expect(three.displayedBatchCostCentavos, 10478);
    expect(three.displayedQuantity(sampleRecipe.ingredients[3]), '3.8');
  });

  test(
    'cost per serving does not inherit rounding from displayed batch total',
    () {
      final recipe = Recipe(
        servings: 5,
        ingredients: const [
          Ingredient(
            name: 'Fixture',
            quantity: 5,
            unit: 'g',
            batchCostCentavos: 2,
          ),
        ],
      );
      final scaled = recipe.scaleTo(2);
      expect(scaled.displayedBatchCostCentavos, 1);
      expect(scaled.displayedCostPerServingCentavos, 0);
    },
  );

  test('target servings outside the supported bounds are rejected', () {
    expect(() => sampleRecipe.scaleTo(0), throwsRangeError);
    expect(() => sampleRecipe.scaleTo(100), throwsRangeError);
  });

  test('currency displays centavos with two digits', () {
    expect(formatCurrency(9), r'RD$0.09');
    expect(formatCurrency(3493), r'RD$34.93');
  });
}
