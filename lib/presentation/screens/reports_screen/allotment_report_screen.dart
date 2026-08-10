import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../blocs/allotment_bloc.dart';
import '../../blocs/allotment_event.dart';
import '../../blocs/allotment_state.dart';
import '../../../core/theme/app_colors.dart';
import '../../../data/models/allotment_model.dart';

class AllotmentReportScreen extends StatefulWidget {
  const AllotmentReportScreen({super.key});

  @override
  State<AllotmentReportScreen> createState() =>
      _AllotmentReportScreenState();
}

class _AllotmentReportScreenState
    extends State<AllotmentReportScreen> {

  @override
  void initState() {
    super.initState();
    // load all allotments when screen opens
    context.read<AllotmentBloc>().add(LoadAllotments());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Allotment Report'),
      ),
      body: BlocBuilder<AllotmentBloc, AllotmentState>(
        builder: (context, state) {

          // show spinner while loading
          if (state is AllotmentLoading) {
            return const Center(
              child: CircularProgressIndicator(
                color: AppColors.primary,
              ),
            );
          }

          // show allotment list when loaded
          if (state is AllotmentLoaded) {

            // if no allotments found
            if (state.allotments.isEmpty) {
              return const Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.swap_horiz,
                      size: 64,
                      color: AppColors.textHint,
                    ),
                    SizedBox(height: 16),
                    Text(
                      'No allotments found',
                      style: TextStyle(
                        color: AppColors.textSecondary,
                        fontSize: 16,
                      ),
                    ),
                  ],
                ),
              );
            }

            return Column(
              children: [

                // ─── Summary Bar ──────────────────────
                Container(
                  color: Colors.white,
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    children: [
                      const Icon(
                        Icons.swap_horiz,
                        color: AppColors.primary,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        'Total Allotments: ${state.allotments.length}',
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 15,
                        ),
                      ),
                    ],
                  ),
                ),

                const Divider(height: 1),

                // ─── Allotment List ───────────────────
                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: state.allotments.length,
                    itemBuilder: (context, index) {
                      final allotment =
                      state.allotments[index];
                      return _buildAllotmentCard(allotment);
                    },
                  ),
                ),
              ],
            );
          }

          // show error
          return const Center(
            child: Text('Could not load allotments'),
          );
        },
      ),
    );
  }

  // ─── Allotment Card ─────────────────────────────────────
  Widget _buildAllotmentCard(AllotmentModel allotment) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // ─── Header Row ─────────────────────────
            Row(
              mainAxisAlignment:
              MainAxisAlignment.spaceBetween,
              children: [
                // weapon name
                Expanded(
                  child: Text(
                    allotment.product,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                // allot type badge
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: allotment.allotType == 'Circle'
                        ? AppColors.circleColor
                        .withOpacity(0.1)
                        : AppColors.divisionColor
                        .withOpacity(0.1),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    allotment.allotType,
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: allotment.allotType == 'Circle'
                          ? AppColors.circleColor
                          : AppColors.divisionColor,
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 10),
            const Divider(height: 1),
            const SizedBox(height: 10),

            // ─── Details ────────────────────────────
            _buildInfoRow(
              icon: Icons.tag,
              label: 'Serial No',
              value: allotment.serialNo,
            ),
            _buildInfoRow(
              icon: Icons.numbers,
              label: 'Model No',
              value: allotment.modelNo,
            ),
            _buildInfoRow(
              icon: Icons.receipt,
              label: 'Invoice No',
              value: allotment.invoiceNo,
            ),
            _buildInfoRow(
              icon: Icons.calendar_today,
              label: 'Date',
              value: allotment.dateOfAllotment,
            ),
            _buildInfoRow(
              icon: Icons.calendar_month,
              label: 'Year',
              value: allotment.allotmentYear,
            ),

            // show circle if allotted to circle
            if (allotment.circleId != null)
              _buildInfoRow(
                icon: Icons.business,
                label: 'Circle',
                value: allotment.circleId!,
              ),

            // show division if allotted to division
            if (allotment.divId != null)
              _buildInfoRow(
                icon: Icons.account_tree,
                label: 'Division',
                value: allotment.divId!,
              ),

            // show comment if exists
            if (allotment.comment != null)
              _buildInfoRow(
                icon: Icons.comment,
                label: 'Comment',
                value: allotment.comment!,
              ),

            const SizedBox(height: 8),

            // ─── Status Badge ────────────────────────
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.available
                        .withOpacity(0.1),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    allotment.status1,
                    style: const TextStyle(
                      color: AppColors.available,
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // ─── Info Row Widget ──────────────────────────────────
  Widget _buildInfoRow({
    required IconData icon,
    required String label,
    required String value,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        children: [
          Icon(
            icon,
            size: 16,
            color: AppColors.textSecondary,
          ),
          const SizedBox(width: 6),
          SizedBox(
            width: 80,
            child: Text(
              label,
              style: const TextStyle(
                fontSize: 13,
                color: AppColors.textSecondary,
              ),
            ),
          ),
          const Text(
            ': ',
            style: TextStyle(
              color: AppColors.textSecondary,
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }
}