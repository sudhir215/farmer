class CropVariety {
  final String id;
  final String name;
  final String imageUrl;
  final String description;
  final String category;
  final double averagePrice;
  final int maturityDays;
  final String growingSeason;

  const CropVariety({
    required this.id,
    required this.name,
    required this.imageUrl,
    required this.description,
    required this.category,
    required this.averagePrice,
    required this.maturityDays,
    required this.growingSeason,
  });

  factory CropVariety.fromJson(Map<String, dynamic> json) {
    return CropVariety(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      imageUrl: json['imageUrl'] ?? '',
      description: json['description'] ?? '',
      category: json['category'] ?? '',
      averagePrice: (json['averagePrice'] ?? 0).toDouble(),
      maturityDays: json['maturityDays'] ?? 0,
      growingSeason: json['growingSeason'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'imageUrl': imageUrl,
      'description': description,
      'category': category,
      'averagePrice': averagePrice,
      'maturityDays': maturityDays,
      'growingSeason': growingSeason,
    };
  }

  // Predefined crop varieties
  static const List<CropVariety> sugarcaneVarieties = [
    CropVariety(
      id: '86032',
      name: '86032',
      imageUrl: 'assets/images/86032.png',
      description: 'High-yielding sugarcane variety suitable for commercial cultivation',
      category: 'Sugarcane',
      averagePrice: 45.0,
      maturityDays: 360,
      growingSeason: 'Kharif',
    ),
    CropVariety(
      id: '10001',
      name: '10001',
      imageUrl: 'assets/images/10001.png',
      description: 'Early maturing sugarcane variety with good sugar content',
      category: 'Sugarcane',
      averagePrice: 42.0,
      maturityDays: 330,
      growingSeason: 'Kharif',
    ),
    CropVariety(
      id: '265',
      name: '265',
      imageUrl: 'assets/images/265.png',
      description: 'Medium duration sugarcane variety resistant to pests',
      category: 'Sugarcane',
      averagePrice: 48.0,
      maturityDays: 345,
      growingSeason: 'Kharif',
    ),
    CropVariety(
      id: '8005',
      name: '8005',
      imageUrl: 'assets/images/8005.jpg',
      description: 'Drought tolerant sugarcane variety for rainfed areas',
      category: 'Sugarcane',
      averagePrice: 40.0,
      maturityDays: 365,
      growingSeason: 'Kharif',
    ),
  ];

  static const List<CropVariety> tomatoVarieties = [
    CropVariety(
      id: 'tmt001',
      name: 'Roma',
      imageUrl: 'assets/images/tomato1.jpg',
      description: 'Classic plum tomato perfect for cooking and sauces',
      category: 'Tomato',
      averagePrice: 35.0,
      maturityDays: 80,
      growingSeason: 'Rabi',
    ),
    CropVariety(
      id: 'tmt002',
      name: 'Cherry',
      imageUrl: 'assets/images/tomato2.png',
      description: 'Sweet cherry tomatoes great for salads and snacking',
      category: 'Tomato',
      averagePrice: 60.0,
      maturityDays: 70,
      growingSeason: 'Rabi',
    ),
    CropVariety(
      id: 'tmt003',
      name: 'Beefsteak',
      imageUrl: 'assets/images/tomato3.png',
      description: 'Large beefsteak tomatoes perfect for sandwiches',
      category: 'Tomato',
      averagePrice: 45.0,
      maturityDays: 85,
      growingSeason: 'Rabi',
    ),
  ];

  static const List<CropVariety> mangoVarieties = [
    CropVariety(
      id: 'mgo001',
      name: 'Alphonso',
      imageUrl: 'assets/images/mango1.jpeg',
      description: 'Premium mango variety known as the king of mangoes',
      category: 'Mango',
      averagePrice: 150.0,
      maturityDays: 120,
      growingSeason: 'Summer',
    ),
    CropVariety(
      id: 'mgo002',
      name: 'Kesar',
      imageUrl: 'assets/images/mango2.jpg',
      description: 'Saffron colored mango with sweet taste and aroma',
      category: 'Mango',
      averagePrice: 120.0,
      maturityDays: 115,
      growingSeason: 'Summer',
    ),
    CropVariety(
      id: 'mgo003',
      name: 'Totapuri',
      imageUrl: 'assets/images/mango3.jpg',
      description: 'Large sized mango variety good for processing',
      category: 'Mango',
      averagePrice: 80.0,
      maturityDays: 110,
      growingSeason: 'Summer',
    ),
    CropVariety(
      id: 'mgo004',
      name: 'Banganapalli',
      imageUrl: 'assets/images/mango4.jpg',
      description: 'Sweet and juicy mango variety with excellent flavor',
      category: 'Mango',
      averagePrice: 100.0,
      maturityDays: 125,
      growingSeason: 'Summer',
    ),
  ];

  static const List<CropVariety> zenduVarieties = [
    CropVariety(
      id: 'znd001',
      name: 'African Marigold',
      imageUrl: 'assets/images/zendu1.jpg',
      description: 'Bright orange marigold flowers, excellent for decoration',
      category: 'Zendu',
      averagePrice: 25.0,
      maturityDays: 60,
      growingSeason: 'Year-round',
    ),
    CropVariety(
      id: 'znd002',
      name: 'French Marigold',
      imageUrl: 'assets/images/zendu2.jpg',
      description: 'Compact marigold variety with dense flowering',
      category: 'Zendu',
      averagePrice: 30.0,
      maturityDays: 55,
      growingSeason: 'Year-round',
    ),
    CropVariety(
      id: 'znd003',
      name: 'Signet Marigold',
      imageUrl: 'assets/images/zendu3.jpg',
      description: 'Dwarf marigold variety perfect for borders',
      category: 'Zendu',
      averagePrice: 20.0,
      maturityDays: 50,
      growingSeason: 'Year-round',
    ),
    CropVariety(
      id: 'znd004',
      name: 'Giant Marigold',
      imageUrl: 'assets/images/zendu4.jpg',
      description: 'Large flowering marigold for show displays',
      category: 'Zendu',
      averagePrice: 35.0,
      maturityDays: 70,
      growingSeason: 'Year-round',
    ),
  ];

  static List<CropVariety> getVarietiesByCategory(String category) {
    switch (category.toLowerCase()) {
      case 'sugarcane':
        return sugarcaneVarieties;
      case 'tomato':
        return tomatoVarieties;
      case 'mango':
        return mangoVarieties;
      case 'zendu':
        return zenduVarieties;
      default:
        return [];
    }
  }
}