import 'package:flutter/material.dart';

import '../models/category.dart';

// Ilk asamada verileri internetten degil, uygulama icinden veriyoruz.
const List<Category> sampleCategories = [
  Category(
    id: 'pharmacy',
    title: 'Eczane',
    icon: Icons.local_pharmacy,
    color: Colors.redAccent,
  ),
  Category(
    id: 'market',
    title: 'Market',
    icon: Icons.shopping_basket,
    color: Colors.green,
  ),
  Category(
    id: 'clothing',
    title: 'Giyim',
    icon: Icons.checkroom,
    color: Colors.orange,
  ),
  Category(
    id: 'hospital',
    title: 'Hastane',
    icon: Icons.local_hospital,
    color: Colors.pink,
  ),
  Category(
    id: 'food',
    title: 'Yemek',
    icon: Icons.restaurant,
    color: Colors.deepOrange,
  ),
  Category(
    id: 'cafe',
    title: 'Kafe',
    icon: Icons.local_cafe,
    color: Colors.brown,
  ),
  Category(
    id: 'places',
    title: 'Gezilecek Yerler',
    icon: Icons.place,
    color: Colors.blue,
  ),
  Category(
    id: 'transport',
    title: 'Ulaşım',
    icon: Icons.directions_bus,
    color: Colors.teal,
  ),
];
