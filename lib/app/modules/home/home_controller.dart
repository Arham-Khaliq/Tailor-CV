import 'package:get/get.dart';
import '../../routes/app_routes.dart';

class HomeController extends GetxController {
  void onStartAnalysis() {
    Get.toNamed(AppRoutes.UPLOAD);
  }

  void onViewHistory() {
    Get.toNamed(AppRoutes.HISTORY);
  }
}
