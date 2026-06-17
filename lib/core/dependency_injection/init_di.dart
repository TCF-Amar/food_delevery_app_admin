import 'package:foodie_admin/core/services/supabase/supabase_services.dart';
import 'package:foodie_admin/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:foodie_admin/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:foodie_admin/features/auth/domain/usecases/check_login_status_usecase.dart';
import 'package:foodie_admin/features/auth/domain/usecases/login_usecase.dart';
import 'package:foodie_admin/features/auth/domain/usecases/logout_usecase.dart';
import 'package:foodie_admin/features/auth/presentation/controllers/auth_controller.dart';
import 'package:foodie_admin/features/auth/presentation/controllers/create_account_controller.dart';
import 'package:foodie_admin/features/dashboard/presentation/controllers/dashboard_controller.dart';
import 'package:get/get.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class InitDi {
  static Future<void> init() async {
    // Services
    await SupabaseServices.init();
    final supabaseClient = Supabase.instance.client;

    // Data Sources
    final authRemoteDataSource = AuthRemoteDataSourceImpl(supabaseClient);

    // Repositories
    final authRepository = AuthRepositoryImpl(authRemoteDataSource);

    // Use Cases
    final loginUseCase = LoginUseCase(authRepository);
    final checkLoginStatusUseCase = CheckLoginStatusUseCase(authRepository);

    // Controllers
    Get.put(AuthController(
      loginUseCase: loginUseCase,
      checkLoginStatusUseCase: checkLoginStatusUseCase,
      logoutUseCase: LogoutUseCase(authRepository),
    ));
    Get.lazyPut(()=> CreateAccountController(), fenix: true);

    Get.lazyPut(() => DashboardController(), fenix: true);
  }
}
