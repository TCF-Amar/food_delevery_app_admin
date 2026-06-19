import 'package:flutter/material.dart';
import 'package:foodie_admin/core/widgets/app_text.dart';
import 'package:foodie_admin/features/auth/presentation/controllers/restaurant_detail_controller.dart';
import 'package:get/get.dart';

class RestaurantDetailPage extends StatelessWidget {
  const RestaurantDetailPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<RestaurantDetailController>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Complete Profile'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Form(
            key: controller.formKey,
            child: Column(
              children: [
                const AppText(
                  'Please provide your restaurant details to continue.',
                  fontSize: 16,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 24),
                _buildTextField(
                  controller: controller.restaurantNameController,
                  label: 'Restaurant Name',
                  validator: (value) => value == null || value.isEmpty
                      ? 'Please enter name'
                      : null,
                ),
                const SizedBox(height: 16),
                _buildTextField(
                  controller: controller.addressController,
                  label: 'Address',
                  validator: (value) => value == null || value.isEmpty
                      ? 'Please enter address'
                      : null,
                ),
                const SizedBox(height: 16),
                _buildTextField(
                  controller: controller.phoneController,
                  label: 'Phone Number',
                  validator: (value) => value == null || value.isEmpty
                      ? 'Please enter phone'
                      : null,
                ),
                const SizedBox(height: 16),
                _buildTextField(
                  controller: controller.emailController,
                  label: 'Email',
                  validator: (value) => value == null || value.isEmpty
                      ? 'Please enter email'
                      : null,
                ),
                const SizedBox(height: 16),
                _buildTextField(
                  controller: controller.deliveryFeeController,
                  label: 'Delivery Fee',
                  keyboardType: TextInputType.number,
                  validator: (value) => value == null || value.isEmpty
                      ? 'Please enter fee'
                      : null,
                ),
                const SizedBox(height: 16),
                _buildTextField(
                  controller: controller.minOrderAmountController,
                  label: 'Minimum Order Amount',
                  keyboardType: TextInputType.number,
                  validator: (value) => value == null || value.isEmpty
                      ? 'Please enter amount'
                      : null,
                ),
                const SizedBox(height: 16),
                _buildTextField(
                  controller: controller.gstPercentageController,
                  label: 'GST Percentage',
                  keyboardType: TextInputType.number,
                  validator: (value) => value == null || value.isEmpty
                      ? 'Please enter GST'
                      : null,
                ),
                const SizedBox(height: 16),
                _buildTextField(
                  controller: controller.openingTimeController,
                  label: 'Opening Time (HH:mm)',
                  validator: (value) => value == null || value.isEmpty
                      ? 'Please enter opening time'
                      : null,
                ),
                const SizedBox(height: 16),
                _buildTextField(
                  controller: controller.closingTimeController,
                  label: 'Closing Time (HH:mm)',
                  validator: (value) => value == null || value.isEmpty
                      ? 'Please enter closing time'
                      : null,
                ),
                const SizedBox(height: 32),
                Obx(() => controller.isLoading.value
                    ? const CircularProgressIndicator()
                    : ElevatedButton(
                        onPressed: controller.updateDetails,
                        child: const Text('Save & Continue'),
                      )),
                const SizedBox(height: 24),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    TextInputType keyboardType = TextInputType.text,
    String? Function(String?)? validator,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      decoration: InputDecoration(
        labelText: label,
        border: const OutlineInputBorder(),
      ),
      validator: validator,
    );
  }
}
