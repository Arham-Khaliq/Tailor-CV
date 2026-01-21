import 'dart:io';
import 'package:file_picker/file_picker.dart';
import 'package:get/get.dart';
import '../../data/services/pdf_service.dart';
import '../../data/models/resume_model.dart';
import '../../routes/app_routes.dart';
import 'package:uuid/uuid.dart';

class UploadController extends GetxController {
  final PdfService _pdfService = Get.find<PdfService>();
  
  final Rx<File?> pickedFile = Rx<File?>(null);
  final RxBool isLoading = false.obs;
  final RxString errorMessage = ''.obs;

  Future<void> pickFile() async {
    errorMessage.value = '';
    try {
      FilePickerResult? result = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['pdf'],
      );

      if (result != null && result.files.single.path != null) {
        pickedFile.value = File(result.files.single.path!);
      }
    } catch (e) {
      errorMessage.value = 'Error picking file: $e';
    }
  }

  Future<void> processAndContinue() async {
    if (pickedFile.value == null) return;
    
    isLoading.value = true;
    errorMessage.value = '';
    
    try {
      String text = await _pdfService.extractText(pickedFile.value!);
      if (text.trim().isEmpty) {
        throw Exception("Could not extract text from PDF. It might be an image scan.");
      }

      // Create Resume Model
      ResumeModel resume = ResumeModel(
        id: const Uuid().v4(),
        fileName: pickedFile.value!.path.split(Platform.pathSeparator).last,
        textContent: text,
        uploadDate: DateTime.now(),
      );

      // Go to next step (Job Input) passing the resume
      Get.toNamed(AppRoutes.JOB_INPUT, arguments: resume);

    } catch (e) {
      errorMessage.value = e.toString();
    } finally {
      isLoading.value = false;
    }
  }
}
