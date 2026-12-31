import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:forme/controllers/shop/shop_state.dart';
import 'package:forme/services/shop_repository.dart';

class ShopCubit extends Cubit<ShopState> {
  ShopCubit(this.repository) : super(ShopState());

  final ShopRepository repository;

  Future<void> load() async {
    emit(ShopState(favorites: repository.cachedFavorites(), cart: repository.cachedCart()));
    await _run(() async {});
  }

  void reset() => emit(ShopState());

  Future<bool> toggleFavorite(int id) => _run(
        () => state.isFavorite(id) ? repository.removeFavorite(id) : repository.addFavorite(id),
      );

  Future<bool> add(int variantId, [int quantity = 1]) {
    final old = state.cart.where((item) => item.variant.id == variantId).firstOrNull;
    return _run(() => repository.saveItem(variantId, (old?.quantity ?? 0) + quantity));
  }

  Future<bool> setQuantity(int variantId, int quantity) =>
      _run(() => repository.saveItem(variantId, quantity));

  Future<bool> remove(int variantId) => _run(() => repository.removeItem(variantId));

  Future<bool> _run(Future<void> Function() action) async {
    try {
      await action();
      final favorites = await repository.getFavorites();
      final cart = await repository.getCart();
      emit(ShopState(favorites: favorites, cart: cart));
      return true;
    } catch (error) {
      debugPrint('$error');
      emit(ShopState(favorites: state.favorites, cart: state.cart, failed: true));
      return false;
    }
  }
}
