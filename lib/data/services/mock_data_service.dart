import '../models/user_model.dart';
import '../models/product_model.dart';
import '../models/allotment_model.dart';
import '../models/circle_model.dart';
import '../models/division_model.dart';
import '../models/subdivision_model.dart';

class MockDataService {
  // Singleton - only one instance of this class exists
  static final MockDataService _instance = MockDataService._internal();
  factory MockDataService() => _instance;
  MockDataService._internal();

  // Fake delay to feel like real API
  Future<void> _delay() =>
      Future.delayed(const Duration(milliseconds: 800));

  // ─── MOCK USERS ──────────────────────────────────────────
  final List<Map<String, String>> _users = [
    {
      'id': 'u1',
      'username': 'ApccfVigilance',
      'password': 'apccf',
      'role': 'APCCF',
      'name': 'APCCF Admin'
    },
    {
      'id': 'u2',
      'username': 'Circle',
      'password': 'ccf',
      'role': 'Circle',
      'name': 'Mysuru Circle Officer'
    },
    {
      'id': 'u3',
      'username': 'Division',
      'password': 'dcf',
      'role': 'Division',
      'name': 'Bengaluru DCF Officer'
    },
  ];

  // ─── MOCK PRODUCTS ───────────────────────────────────────
  final List<ProductModel> _products = [
    ProductModel(
      productId: '1',
      product: 'INSAS Rifle',
      invoiceNo: 'INV-001',
      formFactor: 'Rifle',
      ammunitionId: 'AMM-001',
      registeredByOfficeId: 'OFF-001',
      modelNo: 'INSAS-MK1',
      serialNo: 'KFD-001-A',
      dateOfPurchase: '2024-01-10',
      status: 'Available',
      agency: 'OFB',
      procurementFinancialYear: '2023-24',
      availableStatus: 'Available',
      registeredDatetime: '2024-01-10',
      registeredBy: 'APCCF Admin',
    ),
    ProductModel(
      productId: '2',
      product: 'INSAS Rifle',
      invoiceNo: 'INV-002',
      formFactor: 'Rifle',
      ammunitionId: 'AMM-001',
      registeredByOfficeId: 'OFF-001',
      modelNo: 'INSAS-MK1',
      serialNo: 'KFD-002-A',
      dateOfPurchase: '2024-01-10',
      status: 'Allotted',
      agency: 'OFB',
      procurementFinancialYear: '2023-24',
      availableStatus: 'Allotted',
      registeredDatetime: '2024-01-10',
      registeredBy: 'APCCF Admin',
    ),
    ProductModel(
      productId: '3',
      product: '9mm Pistol',
      invoiceNo: 'INV-003',
      formFactor: 'Pistol',
      ammunitionId: 'AMM-002',
      registeredByOfficeId: 'OFF-001',
      modelNo: 'GLOCK-17',
      serialNo: 'KFD-003-C',
      dateOfPurchase: '2024-02-20',
      status: 'Available',
      agency: 'Glock',
      procurementFinancialYear: '2023-24',
      availableStatus: 'Available',
      registeredDatetime: '2024-02-20',
      registeredBy: 'APCCF Admin',
    ),
    ProductModel(
      productId: '4',
      product: 'Shotgun',
      invoiceNo: 'INV-004',
      formFactor: 'Shotgun',
      ammunitionId: 'AMM-003',
      registeredByOfficeId: 'OFF-001',
      modelNo: 'BERETTA-A300',
      serialNo: 'KFD-004-D',
      dateOfPurchase: '2024-03-01',
      status: 'Allotted',
      agency: 'Beretta',
      procurementFinancialYear: '2023-24',
      availableStatus: 'Allotted',
      registeredDatetime: '2024-03-01',
      registeredBy: 'APCCF Admin',
    ),
  ];

  // ─── MOCK CIRCLES ─────────────────────────────────────────
  final List<CircleModel> _circles = [
    CircleModel(circleId: 'c1', circleEname: 'Mysuru Circle'),
    CircleModel(circleId: 'c2', circleEname: 'Hassan Circle'),
    CircleModel(circleId: 'c3', circleEname: 'Bengaluru Circle'),
    CircleModel(circleId: 'c4', circleEname: 'Mangaluru Circle'),
    CircleModel(circleId: 'c5', circleEname: 'Dharwad Circle'),
  ];

  // ─── MOCK DIVISIONS ───────────────────────────────────────
  final List<DivisionModel> _divisions = [
    DivisionModel(divId: 'd1', circleId: 'c1', divEname: 'Mysuru Division'),
    DivisionModel(divId: 'd2', circleId: 'c1', divEname: 'Mandya Division'),
    DivisionModel(divId: 'd3', circleId: 'c2', divEname: 'Hassan Division'),
    DivisionModel(divId: 'd4', circleId: 'c3', divEname: 'Bengaluru Division'),
    DivisionModel(divId: 'd5', circleId: 'c4', divEname: 'Mangaluru Division'),
  ];

  // ─── MOCK ALLOTMENTS ──────────────────────────────────────
  final List<AllotmentModel> _allotments = [
    AllotmentModel(
      allotId: 'a1',
      allotType: 'Circle',
      officeType: 'APCCF',
      product: 'INSAS Rifle',
      formFactor: 'Rifle',
      serialNo: 'KFD-002-A',
      status1: 'Active',
      dateOfAllotment: '2024-02-01',
      invoiceNo: 'INV-002',
      allotmentYear: '2023-24',
      modelNo: 'INSAS-MK1',
      userOfficeId: 'OFF-001',
      allotedByOfficeId: 'OFF-001',
      circleId: 'c1',
    ),
    AllotmentModel(
      allotId: 'a2',
      allotType: 'Division',
      officeType: 'Circle',
      product: 'Shotgun',
      formFactor: 'Shotgun',
      serialNo: 'KFD-004-D',
      status1: 'Active',
      dateOfAllotment: '2024-03-15',
      invoiceNo: 'INV-004',
      allotmentYear: '2023-24',
      modelNo: 'BERETTA-A300',
      userOfficeId: 'OFF-002',
      allotedByOfficeId: 'OFF-001',
      circleId: 'c1',
      divId: 'd4',
    ),
  ];

  // ─── AUTH ─────────────────────────────────────────────────
  Future<Map<String, String>> login(
      String username, String password) async {
    await _delay();
    final user = _users.firstWhere(
          (u) => u['username'] == username && u['password'] == password,
      orElse: () => {},
    );
    if (user.isEmpty) throw Exception('Invalid username or password');
    return user;
  }

  // ─── PRODUCTS ─────────────────────────────────────────────
  Future<List<ProductModel>> getProducts({
    String? role,
    String? circleId,
    String? divId,
  }) async {
    await _delay();

    // APCCF sees all products
    if (role == 'APCCF' || role == null) {
      return List.from(_products);
    }

    // Circle sees only products allotted to their circle
    if (role == 'Circle') {
      final myAllotments = _allotments
          .where((a) =>
      a.allotType == 'Circle' &&
          a.circleId == circleId)
          .toList();

      final mySerialNos =
      myAllotments.map((a) => a.serialNo).toList();

      return _products
          .where((p) => mySerialNos.contains(p.serialNo))
          .toList();
    }

    // Division sees only products allotted to their division
    if (role == 'Division') {
      final myAllotments = _allotments
          .where((a) =>
      a.allotType == 'Division' &&
          a.divId == divId)
          .toList();

      final mySerialNos =
      myAllotments.map((a) => a.serialNo).toList();

      return _products
          .where((p) => mySerialNos.contains(p.serialNo))
          .toList();
    }

    return List.from(_products);
  }

  Future<void> registerProduct(ProductModel product) async {
    await _delay();
    final exists = _products
        .any((p) => p.serialNo == product.serialNo);
    if (exists) throw Exception('Serial number already exists');
    _products.add(product);
  }

  // ─── ALLOTMENTS ───────────────────────────────────────────
  Future<List<AllotmentModel>> getAllotments() async {
    await _delay();
    return List.from(_allotments);
  }

  Future<void> createAllotment(AllotmentModel allotment) async {
    await _delay();
    _allotments.add(allotment);
    // Update product status to Allotted
    final idx = _products
        .indexWhere((p) => p.serialNo == allotment.serialNo);
    if (idx != -1) {
      final p = _products[idx];
      _products[idx] = ProductModel(
        productId: p.productId,
        product: p.product,
        invoiceNo: p.invoiceNo,
        formFactor: p.formFactor,
        ammunitionId: p.ammunitionId,
        registeredByOfficeId: p.registeredByOfficeId,
        modelNo: p.modelNo,
        serialNo: p.serialNo,
        dateOfPurchase: p.dateOfPurchase,
        status: 'Allotted',
        agency: p.agency,
        procurementFinancialYear: p.procurementFinancialYear,
        availableStatus: 'Allotted',
        registeredDatetime: p.registeredDatetime,
        registeredBy: p.registeredBy,
      );
    }
  }

  // ─── OFFICES ──────────────────────────────────────────────
  Future<List<CircleModel>> getCircles() async {
    await _delay();
    return List.from(_circles);
  }

  Future<List<DivisionModel>> getDivisions({String? circleId}) async {
    await _delay();
    if (circleId != null) {
      return _divisions
          .where((d) => d.circleId == circleId)
          .toList();
    }
    return List.from(_divisions);
  }
}