// The SDK deprecates this library but does not bundle its suggested replacement.
// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:rasa/models/meal.dart';
import 'package:rasa/services/favorites_storage.dart';
import 'package:rasa/widgets/meal_card.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('shows a broken-image icon when the meal image fails to load',
      (tester) async {
    SharedPreferences.setMockInitialValues({});
    await FavoritesStorage.init();

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Center(
            child: SizedBox(
              width: 200,
              height: 240,
              child: MealCard(
                meal: const Meal(
                  id: '1',
                  name: 'Test meal',
                  thumbnail: 'https://example.com/missing-meal.jpg',
                ),
                onTap: () {},
              ),
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.byIcon(Icons.broken_image), findsOneWidget);
  });
}
