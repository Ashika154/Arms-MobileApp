class ProductModel {
  final String productId;
  final String product;          // Product name
  final String invoiceNo;
  final String formFactor;       // Type/shape of weapon
  final String ammunitionId;
  final String registeredByOfficeId;
  final String modelNo;
  final String serialNo;
  final String? description;     // optional
  final String dateOfPurchase;
  final String status;           // Available or Allotted
  final String? invoice;         // optional
  final String agency;           // who supplied it
  final String procurementFinancialYear;
  final String availableStatus;
  final String registeredDatetime;
  final String registeredBy;

  ProductModel({
    required this.productId,
    required this.product,
    required this.invoiceNo,
    required this.formFactor,
    required this.ammunitionId,
    required this.registeredByOfficeId,
    required this.modelNo,
    required this.serialNo,
    this.description,
    required this.dateOfPurchase,
    required this.status,
    this.invoice,
    required this.agency,
    required this.procurementFinancialYear,
    required this.availableStatus,
    required this.registeredDatetime,
    required this.registeredBy,
  });
}