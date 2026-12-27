class Product {
  const Product({
    required this.name,
    required this.material,
    required this.category,
    required this.price,
    required this.rating,
    required this.images,
    this.isNew = false,
  });

  final String name;
  final String material;
  final String category;
  final int price;
  final double rating;
  final List<String> images;
  final bool isNew;

  static const newArrivals = [
    Product(name: 'Aster Lounge Chair', material: 'Cognac leather', category: 'Chairs', price: 185, rating: 4.9, images: ['aster', 'aster_front', 'aster_detail'], isNew: true),
    Product(name: 'Milo Bouclé Sofa', material: 'Ivory bouclé', category: 'Sofas', price: 640, rating: 4.8, images: ['milo']),
  ];

  static const bestSellers = [
    Product(name: 'Vale Side Table', material: 'Solid walnut', category: 'Tables', price: 120, rating: 4.8, images: ['vale']),
    Product(name: 'Luma Table Lamp', material: 'Ivory travertine', category: 'Lighting', price: 89, rating: 4.7, images: ['luma']),
  ];
}
