import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../blocs/product_bloc.dart';
import '../../blocs/product_event.dart';
import '../../blocs/product_state.dart';
import '../../../core/theme/app_colors.dart';

class RegisterProductScreen extends StatefulWidget {
  const RegisterProductScreen({super.key});

  @override
  State<RegisterProductScreen> createState() =>
      _RegisterProductScreenState();
}

class _RegisterProductScreenState
    extends State<RegisterProductScreen> {

  // formKey helps validate all fields at once
  final _formKey = GlobalKey<FormState>();

  // one controller for each text field
  final _productController = TextEditingController();
  final _invoiceController = TextEditingController();
  final _modelNoController = TextEditingController();
  final _serialNoController = TextEditingController();
  final _agencyController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _financialYearController = TextEditingController();

  // dropdown selections
  String _selectedFormFactor = 'Rifle';
  String _selectedAmmunition = 'AMM-001';
  String _selectedDate = '';

  // weapon type options for dropdown
  final List<String> _formFactors = [
    'Rifle',
    'Pistol',
    'Shotgun',
    'Revolver',
    'Carbine',
    'Other',
  ];

  // ammunition options for dropdown
  final List<String> _ammunitions = [
    'AMM-001',
    'AMM-002',
    'AMM-003',
    'AMM-004',
  ];

  @override
  void dispose() {
    // free memory when screen closes
    _productController.dispose();
    _invoiceController.dispose();
    _modelNoController.dispose();
    _serialNoController.dispose();
    _agencyController.dispose();
    _descriptionController.dispose();
    _financialYearController.dispose();
    super.dispose();
  }

  // open date picker when user taps date field
  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime.now(),
    );
    if (picked != null) {
      setState(() {
        // format date as YYYY-MM-DD
        _selectedDate =
        '${picked.year}-${picked.month.toString().padLeft(2, '0')}-${picked.day.toString().padLeft(2, '0')}';
      });
    }
  }

  // called when user clicks Register button
  void _onRegisterPressed() {
    // check all fields are filled
    if (_formKey.currentState!.validate()) {

      // check date is selected
      if (_selectedDate.isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Please select date of purchase'),
            backgroundColor: AppColors.error,
          ),
        );
        return;
      }

      // send RegisterProduct event to ProductBloc
      context.read<ProductBloc>().add(
        RegisterProduct(
          product: _productController.text.trim(),
          invoiceNo: _invoiceController.text.trim(),
          formFactor: _selectedFormFactor,
          ammunitionId: _selectedAmmunition,
          modelNo: _modelNoController.text.trim(),
          serialNo: _serialNoController.text.trim(),
          dateOfPurchase: _selectedDate,
          agency: _agencyController.text.trim(),
          financialYear: _financialYearController.text.trim(),
          registeredBy: 'APCCF Admin',
          description: _descriptionController.text.trim().isEmpty
              ? null
              : _descriptionController.text.trim(),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Register Product'),
        // back button shows automatically
        // because this is a new screen
      ),

      body: BlocConsumer<ProductBloc, ProductState>(

        listener: (context, state) {
          if (state is ProductRegistered) {
            // show success message
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message),
                backgroundColor: AppColors.available,
              ),
            );
            // go back to dashboard
            Navigator.pop(context);
          }

          if (state is ProductError) {
            // show error message
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message),
                backgroundColor: AppColors.error,
              ),
            );
          }
        },

        builder: (context, state) {
          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  // ─── Section Title ─────────────────────
                  _buildSectionTitle('Weapon Information'),
                  const SizedBox(height: 12),

                  // ─── Product Name ──────────────────────
                  _buildTextField(
                    controller: _productController,
                    label: 'Product Name',
                    hint: 'eg: INSAS Rifle',
                    icon: Icons.security,
                  ),
                  const SizedBox(height: 14),

                  // ─── Form Factor Dropdown ──────────────
                  _buildDropdown(
                    label: 'Weapon Type',
                    value: _selectedFormFactor,
                    items: _formFactors,
                    onChanged: (value) {
                      setState(() {
                        _selectedFormFactor = value!;
                      });
                    },
                  ),
                  const SizedBox(height: 14),

                  // ─── Model No ──────────────────────────
                  _buildTextField(
                    controller: _modelNoController,
                    label: 'Model Number',
                    hint: 'eg: INSAS-MK1',
                    icon: Icons.numbers,
                  ),
                  const SizedBox(height: 14),

                  // ─── Serial No ─────────────────────────
                  _buildTextField(
                    controller: _serialNoController,
                    label: 'Serial Number',
                    hint: 'eg: KFD-001-A',
                    icon: Icons.tag,
                  ),
                  const SizedBox(height: 14),

                  // ─── Ammunition Dropdown ───────────────
                  _buildDropdown(
                    label: 'Ammunition Type',
                    value: _selectedAmmunition,
                    items: _ammunitions,
                    onChanged: (value) {
                      setState(() {
                        _selectedAmmunition = value!;
                      });
                    },
                  ),
                  const SizedBox(height: 24),

                  // ─── Section Title ─────────────────────
                  _buildSectionTitle('Purchase Information'),
                  const SizedBox(height: 12),

                  // ─── Invoice No ────────────────────────
                  _buildTextField(
                    controller: _invoiceController,
                    label: 'Invoice Number',
                    hint: 'eg: INV-001',
                    icon: Icons.receipt,
                  ),
                  const SizedBox(height: 14),

                  // ─── Agency ────────────────────────────
                  _buildTextField(
                    controller: _agencyController,
                    label: 'Agency / Supplier',
                    hint: 'eg: OFB',
                    icon: Icons.business,
                  ),
                  const SizedBox(height: 14),

                  // ─── Financial Year ────────────────────
                  _buildTextField(
                    controller: _financialYearController,
                    label: 'Financial Year',
                    hint: 'eg: 2023-24',
                    icon: Icons.calendar_today,
                  ),
                  const SizedBox(height: 14),

                  // ─── Date of Purchase ──────────────────
                  // tap to open date picker
                  GestureDetector(
                    onTap: _pickDate,
                    child: Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: AppColors.border,
                        ),
                      ),
                      child: Row(
                        children: [
                          const Icon(
                            Icons.date_range,
                            color: AppColors.textSecondary,
                          ),
                          const SizedBox(width: 12),
                          Text(
                            _selectedDate.isEmpty
                                ? 'Date of Purchase'
                                : _selectedDate,
                            style: TextStyle(
                              color: _selectedDate.isEmpty
                                  ? AppColors.textHint
                                  : AppColors.textPrimary,
                              fontSize: 16,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 14),

                  // ─── Description ───────────────────────
                  TextFormField(
                    controller: _descriptionController,
                    maxLines: 3,
                    decoration: const InputDecoration(
                      labelText: 'Description (optional)',
                      prefixIcon: Icon(Icons.notes),
                    ),
                  ),
                  const SizedBox(height: 28),

                  // ─── Register Button ───────────────────
                  state is ProductLoading
                      ? const Center(
                    child: CircularProgressIndicator(
                      color: AppColors.primary,
                    ),
                  )
                      : ElevatedButton.icon(
                    onPressed: _onRegisterPressed,
                    icon: const Icon(Icons.save),
                    label: const Text('Register Product'),
                  ),

                  const SizedBox(height: 20),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  // ─── REUSABLE WIDGETS ─────────────────────────────────────

  // section title widget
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

  // text field widget
  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required String hint,
    required IconData icon,
  }) {
    return TextFormField(
      controller: controller,
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        prefixIcon: Icon(icon),
      ),
      // cannot be empty
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'Please enter $label';
        }
        return null;
      },
    );
  }

  // dropdown widget
  Widget _buildDropdown({
    required String label,
    required String value,
    required List<String> items,
    required ValueChanged<String?> onChanged,
  }) {
    return DropdownButtonFormField<String>(
      value: value,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: const Icon(Icons.category),
      ),
      items: items.map((item) {
        return DropdownMenuItem(
          value: item,
          child: Text(item),
        );
      }).toList(),
      onChanged: onChanged,
    );
  }
}