# RecetaPro · Recipe Scaling Demo

A small, standalone Flutter sample inspired by the recipe-scaling flow in [RecetaPro](https://cabr.dev/portafolio). The sample uses a fictional Dominican mangú recipe and prices. It does not contain the private app's source, services, or data.

## Try it

Choose **Scale to 8**. The batch gets twice as large, while its cost per serving stays the same.

| | Original batch | Scaled batch |
| --- | ---: | ---: |
| Servings | 4 | 8 |
| Butter | 30 g | 60 g |
| Batch total | RD$139.71 | RD$279.42 |
| Cost per serving | RD$34.93 | RD$34.93 |

Try the stepper from 4 to 7 servings for a non-integer scale. The batch displays RD$244.49 and the cost per serving still displays RD$34.93.

[Watch the original RecetaPro flow](https://www.linkedin.com/feed/update/urn:li:activity:7535490582937387009/).

## Run locally

Tested with Flutter 3.47.6. Install Flutter and set up either Chrome or an Android emulator/device. The sample does not require sign-in, an API key, a database, or production configuration.

```sh
flutter pub get
flutter run -d chrome
```

For Android, start an emulator or connect a device, then use `flutter devices` and `flutter run -d <device-id>`.

## How it works

- [Recipe model](lib/recipe.dart): immutable base ingredients, integer quantities, and costs stored in centavos. Scaling uses a ratio of target servings to original servings.
- [Flutter screen](lib/main.dart): renders the calculated values. Changing servings always recalculates from the original quantities, not from the previous rounded display.
- [Tests](test): cover proportional scaling, fractional quantities, currency formatting, invalid serving counts, and the UI flow back to four servings.

The exact per-serving cost is the original total divided by the original serving count. The app rounds for display only. For example, with a two-cent batch for five, the batch for two rounds to one cent, but the exact cost per serving is 0.4 cents, so it displays as zero cents. Using the rounded batch total to calculate the unit cost would incorrectly round it up to one cent.

```sh
flutter analyze
flutter test
flutter build web
```

The [GitHub Actions workflow](.github/workflows/flutter.yml) checks formatting, analyzes and tests the app, and builds for web with the pinned SDK.
