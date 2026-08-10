import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../blocs/auth_bloc.dart';
import '../../blocs/auth_event.dart';
import '../../blocs/auth_state.dart';
import '../../blocs/product_bloc.dart';
import '../../blocs/product_event.dart';
import '../../blocs/product_state.dart';
import '../../../core/theme/app_colors.dart';
import 'register_product_screen.dart';
import 'allot_product_screen.dart';
import '../reports_screen/allotment_report_screen.dart';
import '../reports_screen/stock_report_screen.dart';
import '../reports_screen/product_status_screen.dart';

class ApccfDashboard extends StatefulWidget {
  const ApccfDashboard({super.key});

  @override
  State<ApccfDashboard> createState() => _ApccfDashboardState();
}

class _ApccfDashboardState extends State<ApccfDashboard> {

  // tracks which tab is selected in bottom navigation
  int _selectedIndex = 0;

  @override
  void initState() {
    super.initState();
    // load products when dashboard opens
    context.read<ProductBloc>().add(LoadProducts());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      // ─── TOP BAR ────────────────────────────────────────
      appBar: AppBar(
        title: const Column(
          children: [
            Text('Arms Inventory'),
            Text(
              'Karnataka Forest Department',
              style: TextStyle(
                fontSize: 12,
                color: Colors.white70,
              ),
            ),
          ],
        ),
        actions: [
          // logout button
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () => _showLogoutDialog(context),
          ),
        ],
      ),

      // ─── BODY ───────────────────────────────────────────
      body: _selectedIndex == 0
          ? _buildHomeTab()
          : _selectedIndex == 1
          ? _buildProductsTab()
          : _buildReportsTab(),

      // ─── BOTTOM NAVIGATION ──────────────────────────────
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        selectedItemColor: AppColors.primary,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.security_outlined),
            activeIcon: Icon(Icons.security),
            label: 'Products',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.bar_chart_outlined),
            activeIcon: Icon(Icons.bar_chart),
            label: 'Reports',
          ),
        ],
      ),
    );
  }

  // ─── HOME TAB ─────────────────────────────────────────────
  Widget _buildHomeTab() {
    return BlocBuilder<AuthBloc, AuthState>(
      builder: (context, authState) {

        // get logged in user name
        final userName = authState is AuthAuthenticated
            ? authState.user.name
            : 'Admin';

        return BlocBuilder<ProductBloc, ProductState>(
          builder: (context, productState) {

            // count products by status
            int total = 0;
            int available = 0;
            int allotted = 0;

            if (productState is ProductLoaded) {
              total = productState.products.length;
              available = productState.products
                  .where((p) => p.status == 'Available')
                  .length;
              allotted = productState.products
                  .where((p) => p.status == 'Allotted')
                  .length;
            }

            return SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  // ─── Welcome Card ──────────────────────
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [
                          AppColors.primary,
                          AppColors.primaryLight,
                        ],
                      ),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Row(
                      children: [
                        const CircleAvatar(
                          backgroundColor: Colors.white24,
                          child: Icon(
                            Icons.admin_panel_settings,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Column(
                          crossAxisAlignment:
                          CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Welcome, $userName',
                              style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                            const Text(
                              'APCCF Admin',
                              style: TextStyle(
                                color: Colors.white70,
                                fontSize: 13,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 24),

                  // ─── Stats Heading ─────────────────────
                  const Text(
                    'Overview',
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 12),

                  // ─── Stat Cards Grid ───────────────────
                  GridView.count(
                    crossAxisCount: 2,
                    shrinkWrap: true,
                    // disable gridview scroll
                    // parent scrollview handles it
                    physics:
                    const NeverScrollableScrollPhysics(),
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    childAspectRatio: 1.3,
                    children: [
                      _buildStatCard(
                        title: 'Total Arms',
                        value: '$total',
                        icon: Icons.security,
                        color: AppColors.adminColor,
                      ),
                      _buildStatCard(
                        title: 'Available',
                        value: '$available',
                        icon: Icons.check_circle_outline,
                        color: AppColors.available,
                      ),
                      _buildStatCard(
                        title: 'Allotted',
                        value: '$allotted',
                        icon: Icons.send_outlined,
                        color: AppColors.allotted,
                      ),
                      _buildStatCard(
                        title: 'Circles',
                        value: '5',
                        icon: Icons.business_outlined,
                        color: AppColors.circleColor,
                      ),
                    ],
                  ),

                  const SizedBox(height: 24),

                  // ─── Quick Actions ─────────────────────
                  const Text(
                    'Quick Actions',
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 12),

                  _buildActionTile(
                    icon: Icons.add_circle_outline,
                    label: 'Register New Arm',
                    color: AppColors.primary,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const RegisterProductScreen(),
                          ),
                        );
                      },
                  ),

                  _buildActionTile(
                    icon: Icons.send_outlined,
                    label: 'Allot Product',
                    color: AppColors.accent ?? Colors.orange,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const AllotProductScreen(),
                          ),
                        );
                      },
                  ),

                  _buildActionTile(
                    icon: Icons.bar_chart,
                    label: 'View Reports',
                    color: AppColors.adminColor,
                    onTap: () {
                      setState(() => _selectedIndex = 2);
                    },
                  ),

                ],
              ),
            );
          },
        );
      },
    );
  }

  // ─── PRODUCTS TAB ─────────────────────────────────────────
  Widget _buildProductsTab() {
    return BlocBuilder<ProductBloc, ProductState>(
      builder: (context, state) {
        if (state is ProductLoading) {
          return const Center(
            child: CircularProgressIndicator(
              color: AppColors.primary,
            ),
          );
        }

        if (state is ProductLoaded) {
          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: state.products.length,
            itemBuilder: (context, index) {
              final product = state.products[index];
              return Card(
                margin: const EdgeInsets.only(bottom: 10),
                child: ListTile(
                  leading: const CircleAvatar(
                    backgroundColor: AppColors.primary,
                    child: Icon(
                      Icons.security,
                      color: Colors.white,
                    ),
                  ),
                  title: Text(product.product),
                  subtitle: Text('S/N: ${product.serialNo}'),
                  trailing: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: product.status == 'Available'
                          ? AppColors.available.withOpacity(0.1)
                          : AppColors.allotted.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      product.status,
                      style: TextStyle(
                        color: product.status == 'Available'
                            ? AppColors.available
                            : AppColors.allotted,
                        fontWeight: FontWeight.bold,
                        fontSize: 12,
                      ),
                    ),
                  ),
                ),
              );
            },
          );
        }

        return const Center(
          child: Text('No products found'),
        );
      },
    );
  }

  // ─── REPORTS TAB ──────────────────────────────────────────
  Widget _buildReportsTab() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        _buildReportCard(
          title: 'Stock Report',
          subtitle: 'View available and allocated stock',
          icon: Icons.inventory_2_outlined,
          color: AppColors.primary,
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => const StockReportScreen(),
              ),
            );
          },
        ),
        _buildReportCard(
          title: 'Allotment Report',
          subtitle: 'View all allotment history',
          icon: Icons.swap_horiz,
          color: AppColors.accent,
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) =>
                const AllotmentReportScreen(),
              ),
            );
          },
        ),
        _buildReportCard(
          title: 'Product Status',
          subtitle: 'View current location of each arm',
          icon: Icons.track_changes_outlined,
          color: AppColors.adminColor,
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => const ProductStatusScreen(),
              ),
            );
          },
        ),
      ],
    );
  }

  // ─── REUSABLE WIDGETS ──────────────────────────────────────

  // Stat card widget
  Widget _buildStatCard({
    required String title,
    required String value,
    required IconData icon,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // icon circle
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: color, size: 22),
          ),
          const SizedBox(height: 10),
          // number
          Text(
            value,
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          // label
          Text(
            title,
            style: const TextStyle(
              fontSize: 12,
              color: AppColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }

  // Action tile widget
  Widget _buildActionTile({
    required IconData icon,
    required String label,
    required Color color,
    required VoidCallback onTap,
  }) {
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: ListTile(
        leading: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(icon, color: color),
        ),
        title: Text(label),
        trailing: const Icon(
          Icons.arrow_forward_ios,
          size: 16,
        ),
        onTap: onTap,
      ),
    );
  }

  // Report card widget
  Widget _buildReportCard({
    required String title,
    required String subtitle,
    required IconData icon,
    required Color color,
    VoidCallback? onTap,
  }) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        contentPadding: const EdgeInsets.all(16),
        leading: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, color: color, size: 28),
        ),
        title: Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.w600),
        ),
        subtitle: Text(subtitle),
        trailing: const Icon(
          Icons.arrow_forward_ios,
          size: 16,
        ),
        onTap: onTap,
      ),
    );
  }

  // Logout confirmation dialog
  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Logout'),
        content: const Text('Are you sure you want to logout?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              context.read<AuthBloc>().add(LogoutRequested());
              Navigator.pushReplacementNamed(context, '/login');
            },
            child: const Text(
              'Logout',
              style: TextStyle(color: AppColors.error),
            ),
          ),
        ],
      ),
    );
  }
}