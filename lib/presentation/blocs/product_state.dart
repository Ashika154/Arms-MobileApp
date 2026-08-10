import 'package:equatable/equatable.dart';
import '../../data/models/product_model.dart';

abstract class ProductState extends Equatable {
  @override
  List<Object?> get props => [];
}

// Nothing happened yet
class ProductInitial extends ProductState {}

// Data is being fetched - show spinner
class ProductLoading extends ProductState {}

// Data is ready - show product list
class ProductLoaded extends ProductState {
  // all products from service
  final List<ProductModel> products;

  // filtered products based on search
  final List<ProductModel> filteredProducts;

  ProductLoaded({
    required this.products,
    required this.filteredProducts,
  });

  @override
  List<Object?> get props => [products, filteredProducts];
}

// New product saved successfully
class ProductRegistered extends ProductState {
  final String message;

  ProductRegistered(this.message);

  @override
  List<Object?> get props => [message];
}

// Something went wrong - show error
class ProductError extends ProductState {
  final String message;

  ProductError(this.message);

  @override
  List<Object?> get props => [message];
}