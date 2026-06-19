class Place {
  const Place({
    required this.id,
    required this.categoryId,
    required this.name,
    required this.address,
    required this.priceRange,
    required this.description,
    required this.mapQuery,
  });

  // Her mekan icin benzersiz bir kimlik tutuyoruz.
  final String id;

  // Bu mekanin hangi kategoriye ait oldugunu baglar.
  final String categoryId;

  // Mekanin adi.
  final String name;

  // Kullaniciya gosterilecek acik adres.
  final String address;

  // Ogrencinin butceyi hizli anlamasi icin fiyat araligi.
  final String priceRange;

  // Mekan hakkinda kisa aciklama.
  final String description;

  // Harita aramasinda kullanilacak yazi.
  final String mapQuery;
}
