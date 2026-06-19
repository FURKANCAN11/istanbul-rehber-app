import 'package:flutter/material.dart';

class Category {
  const Category({
    required this.id,
    required this.title,
    required this.icon,
    required this.color,
  });

  // Her kategoriyi ayirt etmek icin kisa bir kimlik kullaniyoruz.
  final String id;

  // Kullanicinin ekranda gorecegi kategori adi.
  final String title;

  // Kategoriyi daha hizli anlamak icin ikon kullaniyoruz.
  final IconData icon;

  // Kartlara temel bir renk vermek icin bu alan eklendi.
  final Color color;
}
