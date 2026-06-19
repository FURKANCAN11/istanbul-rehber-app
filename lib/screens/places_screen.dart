import 'package:flutter/material.dart';

import '../data/sample_places.dart';
import '../models/category.dart';
import '../models/place.dart';
import '../widgets/place_card.dart';

class PlacesScreen extends StatefulWidget {
  const PlacesScreen({
    super.key,
    required this.category,
  });

  final Category category;

  @override
  State<PlacesScreen> createState() => _PlacesScreenState();
}

class _PlacesScreenState extends State<PlacesScreen> {
  // TextField icindeki yaziyi kontrol etmek icin controller kullaniyoruz.
  final TextEditingController _searchController = TextEditingController();

  // Kullanici arama yaptikca bu degere yeni metni yazacagiz.
  String _searchText = '';

  @override
  void dispose() {
    // Ekran kapandiginda controller'i temizliyoruz.
    _searchController.dispose();
    super.dispose();
  }

  List<Place> _getFilteredPlaces() {
    // Once sadece secilen kategoriye ait mekanlari aliyoruz.
    final List<Place> categoryPlaces = samplePlaces
        .where((place) => place.categoryId == widget.category.id)
        .toList();

    // Arama kutusu bossa, kategorideki tum mekanlari gosteriyoruz.
    if (_searchText.trim().isEmpty) {
      return categoryPlaces;
    }

    final query = _searchText.toLowerCase().trim();

    // Arama metnini isim, adres ve aciklama alanlarinda kontrol ediyoruz.
    return categoryPlaces.where((place) {
      return place.name.toLowerCase().contains(query) ||
          place.address.toLowerCase().contains(query) ||
          place.description.toLowerCase().contains(query);
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final List<Place> filteredPlaces = _getFilteredPlaces();

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.category.title),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: _searchController,
              decoration: const InputDecoration(
                labelText: 'Mekan ara',
                hintText: 'Isim, adres veya aciklama yaz',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
              ),
              onChanged: (value) {
                // Kullanici yazdikca ekranin yeniden cizilmesini sagliyoruz.
                setState(() {
                  _searchText = value;
                });
              },
            ),
            const SizedBox(height: 16),
            Expanded(
              child: filteredPlaces.isEmpty
                  ? const Center(
                      child: Text(
                        'Aramana uygun mekan bulunamadi.',
                      ),
                    )
                  : ListView.builder(
                      itemCount: filteredPlaces.length,
                      itemBuilder: (context, index) {
                        final place = filteredPlaces[index];
                        return PlaceCard(place: place);
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
