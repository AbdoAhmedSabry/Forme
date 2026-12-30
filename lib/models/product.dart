class Variant {
  Variant.fromMap(Map<String, dynamic> map)
      : id = map['id'],
        name = map['color_name'],
        hex = map['color_hex'],
        images = List<String>.from(map['image_urls'] ?? []),
        glbUrl = map['glb_url'],
        usdzUrl = map['usdz_url'];

  final int id;
  final String name;
  final String hex;
  final List<String> images;
  final String? glbUrl;
  final String? usdzUrl;
}

class Product {
  Product.fromMap(Map<String, dynamic> map)
      : id = map['id'],
        name = map['name'],
        material = map['material'],
        category = map['categories']['name'],
        price = map['price'],
        rating = map['rating'],
        isNew = map['is_new'],
        isBestSeller = map['is_best_seller'],
        variants = (map['product_variants'] as List).map((item) => Variant.fromMap(item)).toList();

  final int id;
  final String name;
  final String material;
  final String category;
  final num price;
  final num rating;
  final bool isNew;
  final bool isBestSeller;
  final List<Variant> variants;

  String? get image => variants.expand((variant) => variant.images).firstOrNull;
}

class CartItem {
  CartItem.fromMap(Map<String, dynamic> map)
      : quantity = map['quantity'],
        variant = Variant.fromMap(map['product_variants']),
        product = Product.fromMap(map['product_variants']['products']);

  final int quantity;
  final Variant variant;
  final Product product;
}
