enum ServiceCategory {
  makeupAndHair('Makeup & Hair', 'Beauty services for your special day'),
  weddingCostumes('Wedding Costumes', 'Elegant attire for bride & groom'),
  photoAndVideo('Photo & Video', 'Capture every precious moment');

  const ServiceCategory(this.label, this.description);
  final String label;
  final String description;
}

class ServiceModel {
  final String id;
  final String name;
  final String description;
  final double price;
  final ServiceCategory category;
  final String imageUrl;
  final List<String> features;
  final bool isPopular;
  final double? discountPrice;

  const ServiceModel({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.category,
    required this.imageUrl,
    this.features = const [],
    this.isPopular = false,
    this.discountPrice,
  });

  ServiceModel copyWith({
    String? id,
    String? name,
    String? description,
    double? price,
    ServiceCategory? category,
    String? imageUrl,
    List<String>? features,
    bool? isPopular,
    double? discountPrice,
  }) {
    return ServiceModel(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      price: price ?? this.price,
      category: category ?? this.category,
      imageUrl: imageUrl ?? this.imageUrl,
      features: features ?? this.features,
      isPopular: isPopular ?? this.isPopular,
      discountPrice: discountPrice ?? this.discountPrice,
    );
  }

  double get effectivePrice => discountPrice ?? price;

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'price': price,
      'category': category.name,
      'imageUrl': imageUrl,
      'features': features,
      'isPopular': isPopular,
      'discountPrice': discountPrice,
    };
  }

  factory ServiceModel.fromMap(Map<String, dynamic> map) {
    return ServiceModel(
      id: map['id'] as String,
      name: map['name'] as String,
      description: map['description'] as String,
      price: (map['price'] as num).toDouble(),
      category: ServiceCategory.values.firstWhere(
        (c) => c.name == map['category'],
      ),
      imageUrl: map['imageUrl'] as String,
      features: List<String>.from(map['features'] as List? ?? []),
      isPopular: map['isPopular'] as bool? ?? false,
      discountPrice: (map['discountPrice'] as num?)?.toDouble(),
    );
  }
}
