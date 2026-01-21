import 'package:get/get.dart';
import '../../data/models/analysis_result_model.dart';
import '../../data/services/storage_service.dart';
import '../../routes/app_routes.dart';

class HistoryController extends GetxController {
  final StorageService _storageService = Get.find<StorageService>();
  
  final RxList<AnalysisResultModel> history = <AnalysisResultModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    loadHistory();
  }

  void loadHistory() {
    history.value = _storageService.getHistory();
    // Sort by date desc
    history.sort((a, b) => b.analysisDate.compareTo(a.analysisDate));
  }
  
  void viewAnalysis(AnalysisResultModel result) {
    Get.toNamed(AppRoutes.ANALYSIS_RESULT, arguments: result);
  }

  Future<void> clearHistory() async {
    await _storageService.clearHistory();
    loadHistory();
  }

  Future<void> deleteAnalysis(String id) async {
    await _storageService.deleteAnalysis(id);
    loadHistory();
  }
}
