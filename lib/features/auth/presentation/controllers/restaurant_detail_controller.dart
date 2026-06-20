import 'package:flutter/material.dart';
import 'package:foodie_admin/core/error/app_error_handler.dart';
import 'package:foodie_admin/core/routes/app_routes.dart';
import 'package:foodie_admin/core/usecases/usecase.dart';
import 'package:foodie_admin/core/utils/app_snackbar.dart';
import 'package:foodie_admin/core/utils/permission_handler.dart';
import 'package:foodie_admin/features/auth/domain/usecases/update_profile_details_usecase.dart';
import 'package:foodie_admin/features/auth/domain/usecases/fetch_restaurant_settings_usecase.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';

class RestaurantDetailController extends GetxController {
  final UpdateProfileDetailsUseCase _updateProfileUseCase;
  final FetchRestaurantSettingsUseCase _fetchSettingsUseCase;

  RestaurantDetailController({
    required UpdateProfileDetailsUseCase updateProfileUseCase,
    required FetchRestaurantSettingsUseCase fetchSettingsUseCase,
  }) : _updateProfileUseCase = updateProfileUseCase,
        _fetchSettingsUseCase = fetchSettingsUseCase;

  final formKey = GlobalKey<FormState>();

  final restaurantNameController = TextEditingController();
  final addressController = TextEditingController();
  final phoneController = TextEditingController();
  final emailController = TextEditingController();
  final deliveryFeeController = TextEditingController();
  final minOrderAmountController = TextEditingController();
  final gstPercentageController = TextEditingController();
  final openingTimeController = TextEditingController();
  final closingTimeController = TextEditingController();

  final isLoading = false.obs;
  final latitude = Rxn<double>();
  final longitude = Rxn<double>();

  @override
  void onInit() {
    super.onInit();
    loadExistingSettings();
  }

  Future<void> loadExistingSettings() async {
    isLoading.value = true;
    final result = await _fetchSettingsUseCase(NoParams());
    result.fold(
      (failure) {
        // Log error but don't block user from filling form
        debugPrint("Error loading settings: ${failure.message}");
      },
      (settings) {
        restaurantNameController.text = settings['restaurant_name']?.toString() ?? '';
        addressController.text = settings['address']?.toString() ?? '';
        phoneController.text = settings['phone']?.toString() ?? '';
        emailController.text = settings['email']?.toString() ?? '';
        deliveryFeeController.text = settings['delivery_fee']?.toString() ?? '';
        minOrderAmountController.text = settings['minimum_order_amount']?.toString() ?? '';
        gstPercentageController.text = settings['gst_percentage']?.toString() ?? '';
        openingTimeController.text = settings['opening_time']?.toString() ?? '';
        closingTimeController.text = settings['closing_time']?.toString() ?? '';
        latitude.value = double.tryParse(settings['latitude']?.toString() ?? '');
        longitude.value = double.tryParse(settings['longitude']?.toString() ?? '');
      },
    );
    isLoading.value = false;
  }

  Future<void> getCurrentLocation() async {
    isLoading.value = true;
    try {
      final hasPermission = await AppPermissionHandler.requestLocation();
      if (!hasPermission) {
        isLoading.value = false;
        return;
      }

      final Position position = await Geolocator.getCurrentPosition();

      latitude.value = position.latitude;
      longitude.value = position.longitude;

      final List<Placemark> placemarks = await placemarkFromCoordinates(
        position.latitude,
        position.longitude,
      );

      if (placemarks.isNotEmpty) {
        final Placemark place = placemarks.first;
        final parts = [
          place.street,
          place.subLocality,
          place.locality,
          place.postalCode,
          place.country
        ].where((element) => element != null && element.isNotEmpty).toList();
        
        addressController.text = parts.join(', ');
      } else {
        addressController.text = "${position.latitude}, ${position.longitude}";
      }

      AppSnackBar.success(
        'Your restaurant location has been successfully fetched.',
        title: 'Location Updated',
      );
    } catch (e) {
      AppErrorHandler.showError(
        error: e,
        title: 'Location Error',
      );
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> updateDetails() async {
    if (!formKey.currentState!.validate()) return;
    isLoading.value = true;

    final settings = {
      'restaurant_name': restaurantNameController.text.trim(),
      'address': addressController.text.trim(),
      'phone': phoneController.text.trim(),
      'email': emailController.text.trim(),
      'delivery_fee': double.tryParse(deliveryFeeController.text) ?? 0.0,
      'minimum_order_amount': double.tryParse(minOrderAmountController.text) ?? 0.0,
      'gst_percentage': double.tryParse(gstPercentageController.text) ?? 5.0,
      'opening_time': openingTimeController.text.trim(),
      'closing_time': closingTimeController.text.trim(),
      'latitude': latitude.value,
      'longitude': longitude.value,
      'is_complete': true,
    };

    final result = await _updateProfileUseCase(
      UpdateProfileParams(settings: settings),
    );

    result.fold(
      (failure) {
        AppErrorHandler.showFailure(
          failure: failure,
          title: 'Update Failed',
        );
      },
      (_) {
        Get.offAllNamed(AppRoutes.home);
      },
    );

    isLoading.value = false;
  }

  @override
  void onClose() {
    restaurantNameController.dispose();
    addressController.dispose();
    phoneController.dispose();
    emailController.dispose();
    deliveryFeeController.dispose();
    minOrderAmountController.dispose();
    gstPercentageController.dispose();
    openingTimeController.dispose();
    closingTimeController.dispose();
    super.onClose();
  }
}
