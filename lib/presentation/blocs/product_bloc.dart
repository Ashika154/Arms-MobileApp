import 'package:arms_inventory/presentation/blocs/product_event.dart';
import 'package:arms_inventory/presentation/blocs/product_state.dart';
import 'package:bloc/bloc.dart';
import '../../data/models/product_model.dart';
import '../../data/services/mock_data_service.dart';


class ProductBloc extends Bloc<ProductEvent, ProductState> {

  // MockDataService to get products
  final MockDataService _mock = MockDataService();

  // _allProducts stores full list
  // so we can restore after search
  List<ProductModel> _allProducts = [];

  ProductBloc() : super(ProductInitial()) {
    on<LoadProducts>(_onLoad);
    on<SearchProducts>(_onSearch);
    on<RegisterProduct>(_onRegister);
  }

  // ─── LOAD ALL PRODUCTS ────────────────────────────────────
  Future<void> _onLoad(
      LoadProducts event,
      Emitter<ProductState> emit,
      ) async {
    emit(ProductLoading());

    try {
      // pass role so correct products are returned
      _allProducts = await _mock.getProducts(
        role: event.role,
        circleId: event.circleId,
        divId: event.divId,
      );

      emit(ProductLoaded(
        products: _allProducts,
        filteredProducts: _allProducts,
      ));

    } catch (e) {
      emit(ProductError('Failed to load products'));
    }
  }
  // ─── SEARCH PRODUCTS ──────────────────────────────────────
  void _onSearch(
      SearchProducts event,
      Emitter<ProductState> emit,
      ) {
    // convert search text to lowercase
    // so INSAS and insas both work
    final query = event.query.toLowerCase();

    // filter products that match search text
    final filtered = _allProducts.where((p) =>
    p.product.toLowerCase().contains(query) ||
        p.serialNo.toLowerCase().contains(query) ||
        p.formFactor.toLowerCase().contains(query)
    ).toList();

    // show filtered list
    // full list stays unchanged
    emit(ProductLoaded(
      products: _allProducts,
      filteredProducts: filtered,
    ));
  }

  // ─── REGISTER NEW PRODUCT ─────────────────────────────────
  Future<void> _onRegister(
      RegisterProduct event,
      Emitter<ProductState> emit,
      ) async {

    emit(ProductLoading());

    try {
      // create new ProductModel from event data
      final newProduct = ProductModel(
        productId: DateTime.now()
            .millisecondsSinceEpoch.toString(),
        product: event.product,
        invoiceNo: event.invoiceNo,
        formFactor: event.formFactor,
        ammunitionId: event.ammunitionId,
        modelNo: event.modelNo,
        serialNo: event.serialNo,
        dateOfPurchase: event.dateOfPurchase,
        status: 'Available',
        agency: event.agency,
        procurementFinancialYear: event.financialYear,
        availableStatus: 'Available',
        registeredDatetime: DateTime.now().toString(),
        registeredBy: event.registeredBy,
        registeredByOfficeId: '',
        description: event.description,
      );

      // save to mock service
      await _mock.registerProduct(newProduct);

      // show success message
      emit(ProductRegistered(
        'Product registered successfully!',
      ));

      // reload products list
      add(LoadProducts());

    } catch (e) {
      emit(ProductError(
        e.toString().replaceAll('Exception: ', ''),
      ));
    }
  }
}