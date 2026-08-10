import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../blocs/product_bloc.dart';
import '../../blocs/product_event.dart';
import '../../blocs/product_state.dart';
import '../../../core/theme/app_colors.dart';
import '../../../data/models/product_model.dart';

class StockReportScreen extends StatefulWidget {
  const StockReportScreen({super.key});

  @override
  State<StockReportScreen> createState() =>
      _StockReportScreenState();
}

class _StockReportScreenState
    extends State<StockReportScreen> {

  @override
  void initState() {
    super.initState();
    // load all products when screen opens
    context.read<ProductBloc>().add(LoadProducts());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Stock Report'),
      ),
      body: BlocBuilder<ProductBloc, ProductState>(
        builder: (context, state) {

          // show spinner while loading
          if (state is ProductLoading) {
            return const Center(
              child: CircularProgressIndicator(
                color: AppColors.primary,
              ),
            );
          }

          if (state is ProductLoaded) {

            // count products
            final total = state.products.length;
            final available = state.products
                .where((p) => p.status == 'Available')
                .length;
            final allotted = state.products
                .where((p) => p.status == 'Allotted')
                .length;

            return Column(
              children: [

                // ─── Summary Card ──────────────────
                Container(
                  color: Colors.white,
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    children: [

                      // Total
                      Expanded(
                        child: _buildSummaryItem(
                          label: 'Total',
                          value: '$total',
                          color: AppColors.adminColor,
                        ),
                      ),

                      // divider
                      Container(
                        width: 1,
                        height: 40,
                        color: AppColors.divider,
                      ),

                      // Available
                      Expanded(
                        child: _buildSummaryItem(
                          label: 'Available',
                          value: '$available',
                          color: AppColors.available,
                        ),
                      ),

                      // divider
                      Container(
                        width: 1,
                        height: 40,
                        color: AppColors.divider,
                      ),

                      // Allotted
                      Expanded(
                        child: _buildSummaryItem(
                          label: 'Allotted',
                          value: '$allotted',
                          color: AppColors.allotted,
                        ),
                      ),
                    ],
                  ),
                ),

                const Divider(height: 1),

                // ─── Search Bar ────────────────────
                Padding(
                  padding: const EdgeInsets.all(12),
                  child: TextField(
                    onChanged: (query) {
                      context.read<ProductBloc>().add(
                        SearchProducts(query),
                      );
                    },
                    decoration: InputDecoration(
                      hintText: 'Search by name or serial no...',
                      prefixIcon: const Icon(Icons.search),
                      filled: true,
                      fillColor: Colors.white,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: const BorderSide(
                          color: AppColors.border,
                        ),
                      ),
                    ),
                  ),
                ),

                // ─── Product List ──────────────────
                Expanded(
                  child: state.filteredProducts.isEmpty
                      ? const Center(
                    child: Text(
                      'No products found',
                      style: TextStyle(
                        color: AppColors.textSecondary,
                      ),
                    ),
                  )
                      : ListView.builder(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                    ),
                    itemCount:
                    state.filteredProducts.length,
                    itemBuilder: (context, index) {
                      final product =
                      state.filteredProducts[index];
                      return _buildProductCard(product);
                    },
                  ),
                ),
              ],
            );
          }

          return const Center(
            child: Text('Could not load stock report'),
          );
        },
      ),
    );
  }

  // ─── Summary Item ──────────────────────────────────────
  Widget _buildSummaryItem({
    required String label,
    required String value,
    required Color color,
  }) {
    return Column(
      children: [
        Text(
          value,
          style: TextStyle(
            fontSize: 26,
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
        Text(
          label,
          style: const TextStyle(
            fontSize: 13,
            color: AppColors.textSecondary,
          ),
        ),
      ],
    );
  }

  // ─── Product Card ──────────────────────────────────────
  Widget _buildProductCard(ProductModel product) {
    final isAvailable = product.status == 'Available';

    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // ─── Header ───────────────────────────
            Row(
              mainAxisAlignment:
              MainAxisAlignment.spaceBetween,
              children: [
                // weapon name
                Expanded(
                  child: Text(
                    product.product,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                // status badge
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: isAvailable
                        ? AppColors.available.withOpacity(0.1)
                        : AppColors.allotted.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    product.status,
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: isAvailable
                          ? AppColors.available
                          : AppColors.allotted,
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 8),
            const Divider(height: 1),
            const SizedBox(height: 8),

            // ─── Details ──────────────────────────
            Row(
              children: [
                // left column
                Expanded(
                  child: Column(
                    crossAxisAlignment:
                    CrossAxisAlignment.start,
                    children: [
                      _buildDetailItem(
                        'Serial No',
                        product.serialNo,
                      ),
                      _buildDetailItem(
                        'Model No',
                        product.modelNo,
                      ),
                      _buildDetailItem(
                        'Type',
                        product.formFactor,
                      ),
                    ],
                  ),
                ),
                // right column
                Expanded(
                  child: Column(
                    crossAxisAlignment:
                    CrossAxisAlignment.start,
                    children: [
                      _buildDetailItem(
                        'Agency',
                        product.agency,
                      ),
                      _buildDetailItem(
                        'Invoice',
                        product.invoiceNo,
                      ),
                      _buildDetailItem(
                        'Year',
                        product.procurementFinancialYear,
                      ),
                    ],
                  ),
                ),
              ],
            ),

            // show purchase date
            const SizedBox(height: 4),
            _buildDetailItem(
              'Date of Purchase',
              product.dateOfPurchase,
            ),

            // show registered by
            _buildDetailItem(
              'Registered By',
              product.registeredBy,
            ),
          ],
        ),
      ),
    );
  }

  // ─── Detail Item ───────────────────────────────────────
  Widget _buildDetailItem(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: RichText(
        text: TextSpan(
          children: [
            TextSpan(
              text: '$label: ',
              style: const TextStyle(
                fontSize: 12,
                color: AppColors.textSecondary,
              ),
            ),
            TextSpan(
              text: value,
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w500,
                color: AppColors.textPrimary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}