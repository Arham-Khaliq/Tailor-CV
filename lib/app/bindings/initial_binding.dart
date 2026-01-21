import 'package:get/get.dart';
import '../data/services/storage_service.dart';
import '../data/services/pdf_service.dart';
import '../data/services/analysis_service.dart';
import '../data/services/ai_service.dart';
import '../data/services/pdf_generator_service.dart';

class InitialBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(PdfService());
    Get.put(AnalysisService());
    Get.put(AIService());
    Get.put(PdfGeneratorService());
    // StorageService is async init, assumed to be awaited in main
  }
}
