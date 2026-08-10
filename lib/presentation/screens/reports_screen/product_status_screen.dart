import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../blocs/product_bloc.dart';
import '../../blocs/product_event.dart';
import '../../blocs/product_state.dart';
import '../../../core/theme/app_colors.dart';
import '../../../data/models/product_model.dart';

class ProductStatusScreen extends StatefulWidget {
  const ProductStatusScreen({super.key});

  @override
  State<ProductStatusScreen> createState() =>
      _ProductStatusScreenState();
}

class _ProductStatusScreenState
    extends State<ProductStatusScreen> {

  @override
  void initState() {
    super.initState();
    context.read<ProductBloc>().add(LoadProducts());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Product Status'),
      ),
      body: BlocBuilder<ProductBloc, ProductState>(
        builder: (context, state) {

          if (state is ProductLoading) {
            return const Center(
              child: CircularProgressIndicator(
                color: AppColors.primary,
              ),
            );
          }

          if (state is ProductLoaded) {
            if (state.products.isEmpty) {
              return const Center(
                child: Text(
                  'No products found',
                  style: TextStyle(
                    color: AppColors.textSecondary,
                  ),
                ),
              );
            }

            return ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: state.products.length,
              itemBuilder: (context, index) {
                final product = state.products[index];
                return _buildStatusCard(product);
              },
            );
          }

          return const Center(
            child: Text('Could not load product status'),
          );
        },
      ),
    );
  }

  // ─── Status Card ──────────────────────────────────────
  Widget _buildStatusCard(ProductModel product) {
    final isAvailable = product.status == 'Available';

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // ─── Weapon Name + Status ──────────────
            Row(
              mainAxisAlignment:
              MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    product.product,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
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

            const SizedBox(height: 10),
            const Divider(height: 1),
            const SizedBox(height: 10),

            // ─── Serial No + Type ──────────────────
            Row(
              children: [
                const Icon(
                  Icons.tag,
                  size: 16,
                  color: AppColors.textSecondary,
                ),
                const SizedBox(width: 6),
                Text(
                  'S/N: ${product.serialNo}',
                  style: const TextStyle(
                    fontSize: 13,
                    color: AppColors.textSecondary,
                  ),
                ),
                const SizedBox(width: 16),
                const Icon(
                  Icons.category,
                  size: 16,
                  color: AppColors.textSecondary,
                ),
                const SizedBox(width: 6),
                Text(
                  product.formFactor,
                  style: const TextStyle(
                    fontSize: 13,
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 8),

            // ─── Current Location ──────────────────
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: isAvailable
                    ? AppColors.available.withOpacity(0.05)
                    : AppColors.allotted.withOpacity(0.05),
                borderRadius: BorderRadius.circular(10),
                border: Border.all(
                  color: isAvailable
                      ? AppColors.available.withOpacity(0.3)
                      : AppColors.allotted.withOpacity(0.3),
                ),
              ),
              child: Row(
                children: [
                  Icon(
                    isAvailable
                        ? Icons.location_on
                        : Icons.send,
                    size: 18,
                    color: isAvailable
                        ? AppColors.available
                        : AppColors.allotted,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      isAvailable
                          ? 'Currently with APCCF HQ'
                          : 'Allotted to office',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                        color: isAvailable
                            ? AppColors.available
                            : AppColors.allotted,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 8),

            // ─── Registered info ───────────────────
            Text(
              'Registered by: ${product.registeredBy}  •  ${product.dateOfPurchase}',
              style: const TextStyle(
                fontSize: 12,
                color: AppColors.textSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}