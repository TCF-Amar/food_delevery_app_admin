import 'package:foodie_admin/core/services/auth/auth_service.dart';
import 'package:foodie_admin/core/services/supabase/supabase_services.dart';
import 'package:foodie_admin/features/controllers/auth/auth_controller.dart';
import 'package:foodie_admin/features/controllers/main/main_controller.dart';
import 'package:get/get.dart';

class InitDi {
  static Future<void> init() async {
    await SupabaseServices.init();
    Get.put(AuthService());
    Get.put(AuthController());

    Get.lazyPut(() => MainController(), fenix: true);
  }
}
