import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/models/nutrition.dart';
import 'package:gymmane/services/local_store.dart';
import 'package:gymmane/state/fit_state.dart';
import 'package:shared_preferences/shared_preferences.dart';

FoodEntry _item(String name, double grams, double kcal) => FoodEntry(
      id: name,
      at: DateTime(2026),
      meal: Meal.breakfast,
      name: name,
      grams: grams,
      per: Macros(kcal: kcal),
    );

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('Fitless: dishes are logged as one group', () {
    setUp(() async {
      SharedPreferences.setMockInitialValues({});
      await Store.instance.init();
      fit.resetAllData();
      fit.onboarded = true;
    });

    final dish = Recipe(id: 'r1', name: 'Eggs on sourdough', items: [
      _item('Egg', 200, 286),
      _item('Sourdough bread', 90, 245),
      _item('Butter', 10, 72),
    ]);

    test('logging a saved dish tags every ingredient with the dish', () {
      final added = fit.logRecipe(dish, meal: Meal.breakfast);
      expect(added, hasLength(3));
      expect(added.map((e) => e.dish).toSet(), {'Eggs on sourdough'});
      expect(added.map((e) => e.dishId).toSet(), hasLength(1));
      expect(added.first.dishId, isNotEmpty);
    });

    test('the same dish logged twice stays two separate plates', () {
      final a = fit.logRecipe(dish, meal: Meal.breakfast);
      final b = fit.logRecipe(dish, meal: Meal.breakfast);
      expect(a.first.dishId, isNot(b.first.dishId));
    });

    test('copying a meal keeps the dish but gives it a new group', () {
      final a = fit.logRecipe(dish, meal: Meal.breakfast);
      final copy = fit.copyMeal(fit.nutritionDay, Meal.breakfast, into: Meal.dinner);
      expect(copy, hasLength(3));
      expect(copy.map((e) => e.dishId).toSet(), hasLength(1));
      expect(copy.first.dishId, isNot(a.first.dishId));
      expect(copy.first.dish, 'Eggs on sourdough');
    });

    test('removing a dish removes all its ingredients and undo brings them back', () {
      final a = fit.logRecipe(dish, meal: Meal.breakfast);
      final kcal = fit.totalOn(fit.nutritionDay).kcal;
      final gone = fit.removeDish(a.first.dishId);
      expect(gone, hasLength(3));
      expect(fit.totalOn(fit.nutritionDay).kcal, 0);
      fit.restoreEntries(gone);
      expect(fit.totalOn(fit.nutritionDay).kcal, kcal);
    });

    test('repeating one ingredient logs it outside the dish', () {
      final a = fit.logRecipe(dish, meal: Meal.breakfast);
      final egg = fit.repeatEntry(a.first)!;
      expect(egg.inDish, isFalse);
      expect(egg.dish, isEmpty);
    });

    test('dish fields survive a save and reload', () {
      final a = fit.logRecipe(dish, meal: Meal.breakfast).first;
      final back = FoodEntry.fromJson(a.toJson());
      expect(back.dish, a.dish);
      expect(back.dishId, a.dishId);
    });

    test('lone foods are untouched', () {
      final e = _item('Banana', 120, 107);
      expect(FoodEntry.fromJson(e.toJson()).inDish, isFalse);
      expect(e.toJson().containsKey('dn'), isFalse);
    });
  });
}
