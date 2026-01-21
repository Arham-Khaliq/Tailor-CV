import 'package:get/get.dart';
import '../../data/models/analysis_result_model.dart';
import '../../data/services/storage_service.dart';
import '../../data/services/ai_service.dart';
import '../../data/services/pdf_generator_service.dart';
import '../../routes/app_routes.dart';
import 'package:open_file/open_file.dart';

class AnalysisController extends GetxController {
  final StorageService _storageService = Get.find<StorageService>();
  final AIService _aiService = Get.find<AIService>();
  final PdfGeneratorService _pdfGeneratorService = Get.find<PdfGeneratorService>();
  
  late AnalysisResultModel result;
  
  final RxBool isGeneratingPdf = false.obs;
  final RxString aiFeedback = ''.obs;

  @override
  void onInit() {
    super.onInit();
    if (Get.arguments is AnalysisResultModel) {
      result = Get.arguments;
      // Pre-fill if already exists (e.g. form history)
      if (result.aiFeedback != null && result.aiFeedback!.isNotEmpty) {
        aiFeedback.value = result.aiFeedback!;
      } else {
        fetchAIFeedback();
      }
      _saveToHistory();
    } else {
      Get.back();
      Get.snackbar("Error", "No analysis result found");
    }
  }

  Future<void> fetchAIFeedback() async {
    // Determine if we should fetch. Only if it's a fresh analysis (which we can't easily distinguish from history view unless we pass a flag).
    // Simpler: If aiFeedback is null/empty, fetch it.
    
    // Check if job description is generic or missing before wasting tokens? 
    // Assuming valid input.
    
    aiFeedback.value = "Analyzing strategic signals...";
    
    try {
      String feedback = await _aiService.generateStrategicFeedback(result.resume.textContent, result.jobDescription.descriptionText);
      aiFeedback.value = feedback;
      
      // Update result object and save to storage
      result = AnalysisResultModel(
        id: result.id,
        resume: result.resume,
        jobDescription: result.jobDescription,
        overallScore: result.overallScore,
        atsScore: result.atsScore,
        keywordMatchPercentage: result.keywordMatchPercentage,
        missingSkills: result.missingSkills,
        suggestedKeywords: result.suggestedKeywords,
        sectionFeedback: result.sectionFeedback,
        aiFeedback: feedback,
        analysisDate: result.analysisDate,
      );
      
      await _saveToHistory();
      
    } catch (e) {
      aiFeedback.value = "Could not generate strategic feedback.";
    }
  }

  Future<void> _saveToHistory() async {
    await _storageService.saveAnalysis(result);
  }

  Future<void> onGenerateTailoredResume() async {
    isGeneratingPdf.value = true;
    try {
      // 1. Generate text via AI
      String tailoredJson = await _aiService.generateTailoredResumeContent(result.resume, result.jobDescription);
      
      // 2. Convert to PDF
      final file = await _pdfGeneratorService.generateResumePdf(tailoredJson);
      
      // 3. Open File
      await OpenFile.open(file.path);
      
      Get.snackbar("Success", "Resume generated at ${file.path}");
    } catch (e) {
      Get.snackbar("Error", "Failed to generate resume: $e");
    } finally {
      isGeneratingPdf.value = false;
    }
  }

  void onHome() {
    Get.offAllNamed(AppRoutes.HOME);
  }
}
