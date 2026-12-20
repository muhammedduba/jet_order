/// Photos and logos exported from the dashboard Figma file. Table cells
/// and product rows pick one by a stable hash of their text.
abstract final class FigmaImages {
  /// Brand and shop logos.
  static const List<String> logos = [
    'assets/images/0300b937f7.jpg',
    'assets/images/068b8f65b9.jpg',
    'assets/images/10b9dca876.jpg',
    'assets/images/1b7b473b9c.jpg',
    'assets/images/22496b4954.jpg',
    'assets/images/391af30624.jpg',
    'assets/images/3c70a266d7.jpg',
    'assets/images/4215e4be5d.jpg',
    'assets/images/44deefa16f.jpg',
    'assets/images/488d06a52a.jpg',
    'assets/images/49917f2cda.jpg',
    'assets/images/5af2c556b3.jpg',
    'assets/images/5c111e832f.jpg',
    'assets/images/7832134469.jpg',
    'assets/images/78862e56be.jpg',
    'assets/images/800940db3f.jpg',
    'assets/images/817215b229.jpg',
    'assets/images/8a9b3abfd6.jpg',
    'assets/images/9a26cb1d85.jpg',
    'assets/images/9ce95d9328.jpg',
    'assets/images/a3c7b0f5f0.jpg',
    'assets/images/afdda28a42.jpg',
    'assets/images/e028cce0df.jpg',
    'assets/images/e2f1a51681.jpg',
    'assets/images/e9b63f30f6.jpg',
    'assets/images/f279d13fea.jpg',
    'assets/images/f6697fff45.jpg',
    'assets/images/f6a2eb3edd.jpg',
  ];

  /// Product photos.
  static const List<String> products = [
    'assets/images/03667b933c.jpg',
    'assets/images/219afb081c.jpg',
    'assets/images/22b7f2421e.jpg',
    'assets/images/30bdfb7448.jpg',
    'assets/images/333c2c081d.jpg',
    'assets/images/3afbe4130d.jpg',
    'assets/images/3c9452f930.jpg',
    'assets/images/4387adc6d1.jpg',
    'assets/images/4510b0fccb.jpg',
    'assets/images/645cea2c7e.jpg',
    'assets/images/66fb33b3f4.jpg',
    'assets/images/6713dc029a.jpg',
    'assets/images/844a4a9ef4.jpg',
    'assets/images/870b4fe51b.jpg',
    'assets/images/8eb1960f52.jpg',
    'assets/images/a46ac3af3a.jpg',
    'assets/images/a799488f0a.jpg',
    'assets/images/ac97d4e44d.jpg',
    'assets/images/b07de6c56f.jpg',
    'assets/images/beee813066.jpg',
    'assets/images/c4c13d5fa6.jpg',
    'assets/images/d371c60acf.jpg',
    'assets/images/d762a1c3dc.jpg',
    'assets/images/e042e1edc4.jpg',
    'assets/images/e65ae50bc2.jpg',
  ];

  /// The delivery areas map.
  static const String map = 'assets/images/e956894100.jpg';

  /// Image of a Figma node by its exported hash.
  static String byHash(String hash) => 'assets/images/$hash.jpg';

  /// A stable logo for [key].
  static String logoFor(String key) => logos[_hash(key) % logos.length];

  /// A stable product photo for [key].
  static String productFor(String key) => products[_hash(key) % products.length];

  static int _hash(String s) => s.codeUnits.fold(7, (h, c) => (h * 31 + c) & 0x7fffffff);
}
