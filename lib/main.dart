import 'package:flutter/material.dart';

import 'recipe.dart';

void main() => runApp(const RecipeScalingApp());

class RecipeScalingApp extends StatelessWidget {
  const RecipeScalingApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'RecetaPro | Batch Scaling',
    debugShowCheckedModeBanner: false,
    theme: ThemeData(
      colorScheme: ColorScheme.fromSeed(
        seedColor: const Color(0xff28624d),
        surface: const Color(0xfffaf7ef),
      ),
      useMaterial3: true,
    ),
    home: const ScalingScreen(),
  );
}

class ScalingScreen extends StatefulWidget {
  const ScalingScreen({super.key});

  @override
  State<ScalingScreen> createState() => _ScalingScreenState();
}

class _ScalingScreenState extends State<ScalingScreen> {
  int _servings = sampleRecipe.servings;

  void _setServings(int servings) => setState(() => _servings = servings);

  @override
  Widget build(BuildContext context) {
    final recipe = sampleRecipe.scaleTo(_servings);
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        title: const Text('RecetaPro'),
        leading: const Icon(Icons.restaurant_menu_rounded),
      ),
      body: SafeArea(
        top: false,
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 620),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  DecoratedBox(
                    decoration: BoxDecoration(
                      color: const Color(0xff174133),
                      borderRadius: BorderRadius.circular(24),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(24),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'BATCH SCALING DEMO',
                            style: theme.textTheme.labelMedium?.copyWith(
                              color: const Color(0xffd6efc5),
                              letterSpacing: 1.6,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 10),
                          Text(
                            'Dominican mangú',
                            style: theme.textTheme.headlineMedium?.copyWith(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 6),
                          const Text(
                            'Scale the ingredients, not the cost per serving.',
                            style: TextStyle(color: Color(0xffe9f3e8)),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  Text('Servings', style: theme.textTheme.titleLarge),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 12,
                    runSpacing: 12,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      IconButton.outlined(
                        tooltip: 'Decrease servings',
                        onPressed: _servings > 1
                            ? () => _setServings(_servings - 1)
                            : null,
                        icon: const Icon(Icons.remove),
                      ),
                      Semantics(
                        liveRegion: true,
                        label: '$_servings servings',
                        excludeSemantics: true,
                        child: Text(
                          '$_servings',
                          style: theme.textTheme.titleLarge,
                        ),
                      ),
                      IconButton.outlined(
                        tooltip: 'Increase servings',
                        onPressed: _servings < 99
                            ? () => _setServings(_servings + 1)
                            : null,
                        icon: const Icon(Icons.add),
                      ),
                      FilledButton.tonal(
                        onPressed: _servings == 8
                            ? null
                            : () => _setServings(8),
                        child: const Text('Scale to 8'),
                      ),
                      TextButton(
                        onPressed: _servings == 4
                            ? null
                            : () => _setServings(4),
                        child: const Text('Reset to 4'),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  Semantics(
                    liveRegion: true,
                    child: Card(
                      margin: EdgeInsets.zero,
                      elevation: 0,
                      color: theme.colorScheme.primaryContainer,
                      child: Padding(
                        padding: const EdgeInsets.all(18),
                        child: LayoutBuilder(
                          builder: (context, constraints) => Wrap(
                            spacing: 20,
                            runSpacing: 16,
                            children: [
                              SizedBox(
                                width: constraints.maxWidth >= 320
                                    ? (constraints.maxWidth - 20) / 2
                                    : constraints.maxWidth,
                                child: _Price(
                                  label: 'Batch total',
                                  centavos: recipe.displayedBatchCostCentavos,
                                ),
                              ),
                              _Price(
                                label: 'Per serving',
                                centavos:
                                    recipe.displayedCostPerServingCentavos,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  Text('Ingredients', style: theme.textTheme.titleLarge),
                  const SizedBox(height: 8),
                  for (final item in recipe.recipe.ingredients)
                    ListTile(
                      contentPadding: EdgeInsets.zero,
                      title: Text(item.name),
                      trailing: Text(
                        '${recipe.displayedQuantity(item)} ${item.unit}',
                      ),
                    ),
                  const Divider(),
                  Text(
                    'Example recipe and fictional prices. Totals use exact proportions before display rounding.',
                    style: theme.textTheme.bodySmall,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _Price extends StatelessWidget {
  const _Price({required this.label, required this.centavos});

  final String label;
  final int centavos;

  @override
  Widget build(BuildContext context) {
    final style = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: style.textTheme.labelLarge),
        const SizedBox(height: 2),
        Text(
          formatCurrency(centavos),
          style: style.textTheme.headlineSmall?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}
