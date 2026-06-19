import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../models/place.dart';

class MapService {
  const MapService._();

  // Google Maps arama linkini tek bir yerde olusturuyoruz.
  static String buildGoogleMapsSearchUrl(Place place) {
    final query = Uri.encodeComponent(place.mapQuery);
    return 'https://www.google.com/maps/search/?api=1&query=$query';
  }

  static Future<void> openInGoogleMaps(
    BuildContext context,
    Place place,
  ) async {
    final url = buildGoogleMapsSearchUrl(place);
    final uri = Uri.parse(url);

    try {
      // Bazi cihazlarda canLaunchUrl gereksiz yere false donebilir.
      // Bu nedenle dogrudan launchUrl deneyip sonucunu kontrol ediyoruz.
      final didLaunch = await launchUrl(
        uri,
        mode: LaunchMode.externalApplication,
      );

      if (didLaunch) {
        return;
      }

      if (!context.mounted) {
        return;
      }

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Harita acilamadi. Link baslatilamadi: $url',
          ),
        ),
      );
    } catch (error) {
      // Hata firlatilirsa detayini kullaniciya gostermek hata ayiklamayi kolaylastirir.
      if (!context.mounted) {
        return;
      }

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Harita acilamadi. Hata detayi: $error',
          ),
        ),
      );
    }
  }
}
