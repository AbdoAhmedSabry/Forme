import 'package:forme/models/product.dart';

sealed class ProductState {}

class ProductLoading extends ProductState {}

class ProductLoaded extends ProductState {
  ProductLoaded(this.products);

  final List<Product> products;
}

class ProductError extends ProductState {}
