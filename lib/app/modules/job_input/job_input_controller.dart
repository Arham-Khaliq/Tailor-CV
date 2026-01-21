import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:uuid/uuid.dart';
import '../../data/services/analysis_service.dart';
import '../../data/models/resume_model.dart';
import '../../data/models/job_description_model.dart';
import '../../data/models/analysis_result_model.dart';
import '../../routes/app_routes.dart';

class JobInputController extends GetxController {
  final AnalysisService _analysisService = Get.find<AnalysisService>();
  
  late ResumeModel resume;
  final TextEditingController jobTextController = TextEditingController();
  final TextEditingController roleTitleController = TextEditingController();

  final RxBool isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    if (Get.arguments is ResumeModel) {
      resume = Get.arguments;
    } else {
      Get.back(); // Error go back
      Get.snackbar("Error", "Resume data missing");
    }
  }

  Future<void> analyze() async {
    if (jobTextController.text.trim().isEmpty) {
      Get.snackbar("Required", "Please paste job description");
      return;
    }

    isLoading.value = true;
    try {
      JobDescriptionModel job = JobDescriptionModel(
        id: const Uuid().v4(),
        roleTitle: roleTitleController.text.isEmpty ? "Target Role" : roleTitleController.text,
        descriptionText: jobTextController.text,
      );

      AnalysisResultModel result = await _analysisService.analyzeResume(resume, job);
      
      Get.offNamed(AppRoutes.ANALYSIS_RESULT, arguments: result);

    } catch (e) {
      Get.snackbar("Error", "Analysis failed: $e");
    } finally {
      isLoading.value = false;
    }
  }

  @override
  void onClose() {
    jobTextController.dispose();
    roleTitleController.dispose();
    super.onClose();
  }
}
