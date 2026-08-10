import 'package:equatable/equatable.dart';

abstract class ProductEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

// When products screen opens - load all products
class LoadProducts extends ProductEvent {
  final String? role;
  final String? circleId;
  final String? divId;

  LoadProducts({
    this.role,
    this.circleId,
    this.divId,
  });
}

// When user types in search box
class SearchProducts extends ProductEvent {
  final String query; // what user typed

  SearchProducts(this.query);

  @override
  List<Object?> get props => [query];
}

// When user submits register product form
class RegisterProduct extends ProductEvent {
  final String product;
  final String invoiceNo;
  final String formFactor;
  final String ammunitionId;
  final String modelNo;
  final String serialNo;
  final String dateOfPurchase;
  final String agency;
  final String financialYear;
  final String registeredBy;
  final String? description;

  RegisterProduct({
    required this.product,
    required this.invoiceNo,
    required this.formFactor,
    required this.ammunitionId,
    required this.modelNo,
    required this.serialNo,
    required this.dateOfPurchase,
    required this.agency,
    required this.financialYear,
    required this.registeredBy,
    this.description,
  });

  @override
  List<Object?> get props => [serialNo];
}