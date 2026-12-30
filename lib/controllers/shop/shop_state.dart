import 'package:forme/models/product.dart';

class ShopState {
  ShopState({this.favorites = const [], this.cart = const [], this.loading = false, this.failed = false});

  final List<Product> favorites;
  final List<CartItem> cart;
  final bool loading;
  final bool failed;

  bool isFavorite(int id) => favorites.any((product) => product.id == id);

  num get total => cart.fold(0, (sum, item) => sum + item.product.price * item.quantity);
}
