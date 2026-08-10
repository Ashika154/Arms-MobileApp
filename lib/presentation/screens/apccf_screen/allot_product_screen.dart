import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../blocs/product_bloc.dart';
import '../../blocs/product_state.dart';
import '../../blocs/allotment_bloc.dart';
import '../../blocs/allotment_event.dart';
import '../../blocs/allotment_state.dart';
import '../../../core/theme/app_colors.dart';
import '../../../data/models/product_model.dart';
import '../../../data/models/circle_model.dart';
import '../../../data/models/division_model.dart';

class AllotProductScreen extends StatefulWidget {
  const AllotProductScreen({super.key});

  @override
  State<AllotProductScreen> createState() =>
      _AllotProductScreenState();
}

class _AllotProductScreenState
    extends State<AllotProductScreen> {

  ProductModel? _selectedProduct;
  String _allotType = 'Circle';
  CircleModel? _selectedCircle;
  DivisionModel? _selectedDivision;
  final _commentController = TextEditingController();
  final _yearController = TextEditingController();

  // store circles and divisions locally
  // so dropdown stays even when state changes
  List<CircleModel> _circles = [];
  List<DivisionModel> _divisions = [];

  @override
  void initState() {
    super.initState();
    _yearController.text = '2024-25';
    // load circles when screen opens
    context.read<AllotmentBloc>().add(LoadCircles());
  }

  @override
  void dispose() {
    _commentController.dispose();
    _yearController.dispose();
    super.dispose();
  }

  void _onAllotTypeChanged(String type) {
    setState(() {
      _allotType = type;
      _selectedCircle = null;
      _selectedDivision = null;
      _divisions = []; // clear divisions
    });
    // always reload circles
    context.read<AllotmentBloc>().add(LoadCircles());
  }

  void _onCircleSelected(CircleModel? circle) {
    setState(() {
      _selectedCircle = circle;
      _selectedDivision = null;
      _divisions = []; // clear old divisions
    });

    // load divisions only if Division type selected
    if (_allotType == 'Division' && circle != null) {
      context.read<AllotmentBloc>().add(
        LoadDivisions(circle.circleId),
      );
    }
  }

  void _onAllotPressed() {
    if (_selectedProduct == null) {
      _showError('Please select a product');
      return;
    }
    if (_selectedCircle == null) {
      _showError('Please select a circle');
      return;
    }
    if (_allotType == 'Division' &&
        _selectedDivision == null) {
      _showError('Please select a division');
      return;
    }

    context.read<AllotmentBloc>().add(
      CreateAllotment(
        serialNo: _selectedProduct!.serialNo,
        product: _selectedProduct!.product,
        formFactor: _selectedProduct!.formFactor,
        allotType: _allotType,
        circleId: _selectedCircle?.circleId,
        divId: _selectedDivision?.divId,
        invoiceNo: _selectedProduct!.invoiceNo,
        modelNo: _selectedProduct!.modelNo,
        allotmentYear: _yearController.text.trim(),
        userOfficeId: 'OFF-001',
        allotedByOfficeId: 'OFF-001',
        comment: _commentController.text.trim().isEmpty
            ? null
            : _commentController.text.trim(),
      ),
    );
  }

  void _showError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: AppColors.error,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Allot Product'),
      ),
      body: BlocConsumer<AllotmentBloc, AllotmentState>(
        listener: (context, state) {

          // save circles to local list when loaded
          if (state is CirclesLoaded) {
            setState(() {
              _circles = state.circles;
            });
          }

          // save divisions to local list when loaded
          if (state is DivisionsLoaded) {
            setState(() {
              _divisions = state.divisions;
            });
          }

          if (state is AllotmentCreated) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message),
                backgroundColor: AppColors.available,
              ),
            );
            Navigator.pop(context);
          }

          if (state is AllotmentError) {
            _showError(state.message);
          }
        },
        builder: (context, state) {
          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                // ─── Select Product ──────────────────
                _buildSectionTitle('Select Product'),
                const SizedBox(height: 12),

                BlocBuilder<ProductBloc, ProductState>(
                  builder: (context, productState) {
                    final availableProducts =
                    productState is ProductLoaded
                        ? productState.products
                        .where((p) =>
                    p.status == 'Available')
                        .toList()
                        : <ProductModel>[];

                    return DropdownButtonFormField<ProductModel>(
                      value: _selectedProduct,
                      hint: const Text('Select available arm'),
                      decoration: const InputDecoration(
                        prefixIcon: Icon(Icons.security),
                      ),
                      items: availableProducts.map((p) {
                        return DropdownMenuItem(
                          value: p,
                          child: Text(
                            '${p.product} - ${p.serialNo}',
                            overflow: TextOverflow.ellipsis,
                          ),
                        );
                      }).toList(),
                      onChanged: (p) {
                        setState(() {
                          _selectedProduct = p;
                        });
                      },
                    );
                  },
                ),

                const SizedBox(height: 24),

                // ─── Allot Type ──────────────────────
                _buildSectionTitle('Allot To'),
                const SizedBox(height: 12),

                Row(
                  children: [
                    // Circle button
                    Expanded(
                      child: GestureDetector(
                        onTap: () =>
                            _onAllotTypeChanged('Circle'),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            vertical: 12,
                          ),
                          decoration: BoxDecoration(
                            color: _allotType == 'Circle'
                                ? AppColors.circleColor
                                : AppColors.circleColor
                                .withOpacity(0.1),
                            borderRadius:
                            BorderRadius.circular(12),
                            border: Border.all(
                              color: AppColors.circleColor,
                            ),
                          ),
                          child: Text(
                            'Circle',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: _allotType == 'Circle'
                                  ? Colors.white
                                  : AppColors.circleColor,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    // Division button
                    Expanded(
                      child: GestureDetector(
                        onTap: () =>
                            _onAllotTypeChanged('Division'),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            vertical: 12,
                          ),
                          decoration: BoxDecoration(
                            color: _allotType == 'Division'
                                ? AppColors.divisionColor
                                : AppColors.divisionColor
                                .withOpacity(0.1),
                            borderRadius:
                            BorderRadius.circular(12),
                            border: Border.all(
                              color: AppColors.divisionColor,
                            ),
                          ),
                          child: Text(
                            'Division',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: _allotType == 'Division'
                                  ? Colors.white
                                  : AppColors.divisionColor,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 14),

                // ─── Circle Dropdown ─────────────────
                // always show circle dropdown
                _circles.isEmpty
                    ? const Center(
                  child: CircularProgressIndicator(
                    color: AppColors.primary,
                  ),
                )
                    : DropdownButtonFormField<CircleModel>(
                  value: _selectedCircle,
                  hint: const Text('Select Circle'),
                  decoration: const InputDecoration(
                    prefixIcon: Icon(Icons.business),
                  ),
                  items: _circles.map((c) {
                    return DropdownMenuItem(
                      value: c,
                      child: Text(c.circleEname),
                    );
                  }).toList(),
                  onChanged: (c) =>
                      _onCircleSelected(c),
                ),

                const SizedBox(height: 14),

                // ─── Division Dropdown ───────────────
                // only show if Division type selected
                if (_allotType == 'Division') ...[

                  // show loading if circle selected
                  // but divisions not loaded yet
                  _selectedCircle != null &&
                      _divisions.isEmpty
                      ? const Center(
                    child: CircularProgressIndicator(
                      color: AppColors.primary,
                    ),
                  )
                      : _divisions.isEmpty
                      ? const Text(
                    'Please select a circle first',
                    style: TextStyle(
                      color: AppColors.textSecondary,
                    ),
                  )
                      : DropdownButtonFormField<DivisionModel>(
                    value: _selectedDivision,
                    hint: const Text('Select Division'),
                    decoration: const InputDecoration(
                      prefixIcon: Icon(Icons.account_tree),
                    ),
                    items: _divisions.map((d) {
                      return DropdownMenuItem<DivisionModel>(
                        value: d,
                        child: Text(d.divEname),
                      );
                    }).toList(),
                    onChanged: (d) {
                      setState(() {
                        _selectedDivision = d;
                      });
                    },
                  ),

                  const SizedBox(height: 14),
                ],

                // ─── Financial Year ──────────────────
                TextFormField(
                  controller: _yearController,
                  decoration: const InputDecoration(
                    labelText: 'Allotment Year',
                    prefixIcon: Icon(Icons.calendar_today),
                  ),
                ),

                const SizedBox(height: 14),

                // ─── Comment ─────────────────────────
                TextFormField(
                  controller: _commentController,
                  maxLines: 2,
                  decoration: const InputDecoration(
                    labelText: 'Comment (optional)',
                    prefixIcon: Icon(Icons.comment),
                  ),
                ),

                const SizedBox(height: 28),

                // ─── Allot Button ─────────────────────
                state is AllotmentLoading
                    ? const Center(
                  child: CircularProgressIndicator(
                    color: AppColors.primary,
                  ),
                )
                    : ElevatedButton.icon(
                  onPressed: _onAllotPressed,
                  icon: const Icon(Icons.send),
                  label: const Text('Allot Product'),
                ),

                const SizedBox(height: 20),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.bold,
        color: AppColors.primary,
      ),
    );
  }
}