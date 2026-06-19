import 'package:flutter/material.dart';

import '../data/sample_categories.dart';
import '../models/category.dart';
import '../widgets/category_card.dart';
import 'places_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  void _openPlacesScreen(BuildContext context, Category category) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => PlacesScreen(category: category),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('İSTANBUL MİSAFİR REHBERİ'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'BİR KATEGORİ SEÇ',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 8),
            const Text(
              // Kullaniciya ekranda ne yapacagini acikca soyluyoruz.
              'Günlük ihtiyaçların için bir kategoriye dokun ve yakın yerleri gör.',
            ),
            const SizedBox(height: 16),
            Expanded(
              child: GridView.builder(
                itemCount: sampleCategories.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 12,
                  crossAxisSpacing: 12,
                  childAspectRatio: 1.05,
                ),
                itemBuilder: (context, index) {
                  final category = sampleCategories[index];

                  return CategoryCard(
                    category: category,
                    onTap: () => _openPlacesScreen(context, category),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
