import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:forme/controllers/product/product_state.dart';
import 'package:forme/services/product_repository.dart';

class ProductCubit extends Cubit<ProductState> {
  ProductCubit(this.repository) : super(ProductLoading());

  final ProductRepository repository;

  Future<void> load() async {
    final cached = repository.cached();
    emit(cached.isEmpty ? ProductLoading() : ProductLoaded(cached));
    try {
      final products = await repository.getProducts();
      if (!isClosed) emit(ProductLoaded(products));
    } catch (error) {
      debugPrint('$error');
      if (!isClosed && cached.isEmpty) emit(ProductError());
    }
  }
}
