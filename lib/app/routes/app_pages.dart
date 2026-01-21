import 'package:get/get.dart';
import 'app_routes.dart';
import '../modules/home/home_view.dart';
import '../modules/home/home_controller.dart';
import '../modules/upload/upload_view.dart';
import '../modules/upload/upload_controller.dart';
import '../modules/job_input/job_input_view.dart';
import '../modules/job_input/job_input_controller.dart';
import '../modules/analysis/analysis_view.dart';
import '../modules/analysis/analysis_controller.dart';
import '../modules/history/history_view.dart';
import '../modules/history/history_controller.dart';
import '../modules/splash/splash_view.dart';
import '../modules/splash/splash_controller.dart';

class AppPages {
  static final pages = [
    GetPage(
      name: AppRoutes.SPLASH,
      page: () => const SplashView(),
      binding: BindingsBuilder(() {
        Get.put(SplashController());
      }),
    ),
    GetPage(
      name: AppRoutes.HOME,
      page: () => const HomeView(),
      binding: BindingsBuilder(() {
        Get.put(HomeController());
      }),
    ),
    GetPage(
      name: AppRoutes.UPLOAD,
      page: () => const UploadView(),
      binding: BindingsBuilder(() {
        Get.put(UploadController());
      }),
    ),
    GetPage(
      name: AppRoutes.JOB_INPUT,
      page: () => const JobInputView(),
      binding: BindingsBuilder(() {
        Get.put(JobInputController());
      }),
    ),
    GetPage(
      name: AppRoutes.ANALYSIS_RESULT,
      page: () => const AnalysisView(),
      binding: BindingsBuilder(() {
        Get.put(AnalysisController());
      }),
    ),
    GetPage(
      name: AppRoutes.HISTORY,
      page: () => const HistoryView(),
      binding: BindingsBuilder(() {
        Get.put(HistoryController());
      }),
    ),
  ];
}
