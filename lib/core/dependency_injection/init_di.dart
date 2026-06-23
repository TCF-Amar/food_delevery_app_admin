import 'package:foodie_admin/core/services/supabase/supabase_services.dart';
import 'package:foodie_admin/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:foodie_admin/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:foodie_admin/features/auth/domain/usecases/check_login_status_usecase.dart';
import 'package:foodie_admin/features/auth/domain/usecases/login_usecase.dart';
import 'package:foodie_admin/features/auth/domain/usecases/logout_usecase.dart';
import 'package:foodie_admin/features/auth/domain/usecases/register_usecase.dart';
import 'package:foodie_admin/features/auth/domain/usecases/check_profile_completion_usecase.dart';
import 'package:foodie_admin/features/auth/domain/usecases/update_profile_details_usecase.dart';
import 'package:foodie_admin/features/auth/domain/usecases/fetch_restaurant_settings_usecase.dart';
import 'package:foodie_admin/features/auth/presentation/controllers/auth_controller.dart';
import 'package:foodie_admin/features/auth/presentation/controllers/create_account_controller.dart';
import 'package:foodie_admin/features/auth/presentation/controllers/restaurant_detail_controller.dart';
import 'package:foodie_admin/features/dashboard/presentation/controllers/dashboard_controller.dart';
import 'package:foodie_admin/features/home/data/home_remote_datasourse.dart';
import 'package:foodie_admin/features/home/presentation/controllers/home_controller.dart';
import 'package:foodie_admin/features/food/data/datasources/food_remote_data_source.dart';
import 'package:foodie_admin/features/food/data/repositories/food_repository_impl.dart';
import 'package:foodie_admin/features/food/domain/usecases/add_food_item_usecase.dart';
import 'package:foodie_admin/features/food/domain/usecases/create_category_usecase.dart';
import 'package:foodie_admin/features/food/domain/usecases/fetch_categories_usecase.dart';
import 'package:foodie_admin/features/food/domain/usecases/fetch_food_items_usecase.dart';
import 'package:foodie_admin/features/food/domain/usecases/update_food_item_availability_usecase.dart';
import 'package:foodie_admin/features/food/domain/usecases/update_food_item_usecase.dart';
import 'package:foodie_admin/features/food/presentation/controllers/add_food_item_controller.dart';
import 'package:foodie_admin/features/food/presentation/controllers/edit_food_item_controller.dart';
import 'package:foodie_admin/features/food/presentation/controllers/food_list_controller.dart';
import 'package:get/get.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class InitDi {
  static Future<void> init() async {
    // Services
    await SupabaseServices.init();
    final supabaseClient = Supabase.instance.client;

    // Data Sources
    final authRemoteDataSource = AuthRemoteDataSourceImpl(supabaseClient);
    final foodRemoteDataSource = FoodRemoteDataSourceImpl(supabaseClient);

    // Repositories
    final authRepository = AuthRepositoryImpl(authRemoteDataSource);
    final foodRepository = FoodRepositoryImpl(foodRemoteDataSource);

    // Use Cases
    final loginUseCase = LoginUseCase(authRepository);
    final checkLoginStatusUseCase = CheckLoginStatusUseCase(authRepository);
    final registerUseCase = RegisterUseCase(authRepository);
    final checkProfileCompletionUseCase =
        CheckProfileCompletionUseCase(authRepository);
    final updateProfileDetailsUseCase =
        UpdateProfileDetailsUseCase(authRepository);
    final fetchRestaurantSettingsUseCase =
        FetchRestaurantSettingsUseCase(authRepository);

    // Controllers
    Get.put(AuthController(
      loginUseCase: loginUseCase,
      checkLoginStatusUseCase: checkLoginStatusUseCase,
      logoutUseCase: LogoutUseCase(authRepository),
      checkProfileCompletionUseCase: checkProfileCompletionUseCase,
    ));
    Get.lazyPut(() => CreateAccountController(registerUseCase: registerUseCase),
        fenix: true);

    // Food Use Cases
    final fetchCategoriesUseCase = FetchCategoriesUseCase(foodRepository);
    final createCategoryUseCase = CreateCategoryUseCase(foodRepository);
    final addFoodItemUseCase = AddFoodItemUseCase(foodRepository);
    final fetchFoodItemsUseCase = FetchFoodItemsUseCase(foodRepository);
    final updateFoodItemAvailabilityUseCase =
        UpdateFoodItemAvailabilityUseCase(foodRepository);
    final updateFoodItemUseCase = UpdateFoodItemUseCase(foodRepository);

    Get.lazyPut(
        () => RestaurantDetailController(
              updateProfileUseCase: updateProfileDetailsUseCase,
              fetchSettingsUseCase: fetchRestaurantSettingsUseCase,
            ),
        fenix: true);

    Get.lazyPut(
      () => AddFoodItemController(
        fetchCategoriesUseCase: fetchCategoriesUseCase,
        createCategoryUseCase: createCategoryUseCase,
        addFoodItemUseCase: addFoodItemUseCase,
      ),
      fenix: true,
    );

    Get.lazyPut(
      () => EditFoodItemController(
        fetchCategoriesUseCase: fetchCategoriesUseCase,
        createCategoryUseCase: createCategoryUseCase,
        updateFoodItemUseCase: updateFoodItemUseCase,
      ),
      fenix: true,
    );

    Get.lazyPut(
      () => FoodListController(
        fetchFoodItemsUseCase: fetchFoodItemsUseCase,
        updateFoodItemAvailabilityUseCase: updateFoodItemAvailabilityUseCase,
        fetchCategoriesUseCase: fetchCategoriesUseCase,
        createCategoryUseCase: createCategoryUseCase,
      ),
      fenix: true,
    );
    Get.lazyPut(() => HomeRemoteDatasourse(supabaseClient), fenix: true);
    Get.lazyPut(() => HomeController(homeDataSource: Get.find<HomeRemoteDatasourse>()), fenix: true);
    Get.lazyPut(() => DashboardController(), fenix: true);
  }
}
