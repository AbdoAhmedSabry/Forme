import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:forme/controllers/product/product_state.dart';
import 'package:forme/services/product_repository.dart';

class ProductCubit extends Cubit<ProductState> {
  ProductCubit(this.repository) : super(ProductLoading());

  final ProductRepository repository;

  Future<void> load() async {
    emit(ProductLoading());
    try {
      emit(ProductLoaded(await repository.getProducts()));
    } catch (error) {
      debugPrint('$error');
      emit(ProductError());
    }
  }
}
