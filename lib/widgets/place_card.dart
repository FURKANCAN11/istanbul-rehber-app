import 'package:flutter/material.dart';

import '../models/place.dart';
import '../services/map_service.dart';

class PlaceCard extends StatelessWidget {
  const PlaceCard({
    super.key,
    required this.place,
  });

  final Place place;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              place.name,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            Text('Adres: ${place.address}'),
            const SizedBox(height: 6),
            Text('Fiyat araligi: ${place.priceRange}'),
            const SizedBox(height: 6),
            Text(place.description),
            const SizedBox(height: 12),
            Align(
              alignment: Alignment.centerRight,
              child: FilledButton.icon(
                // Butona basildiginda ilgili mekani Google Maps'te aciyoruz.
                onPressed: () => MapService.openInGoogleMaps(context, place),
                icon: const Icon(Icons.map_outlined),
                label: const Text('Haritada Ac'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
