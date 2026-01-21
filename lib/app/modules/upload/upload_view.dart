import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'upload_controller.dart';
import 'dart:io';

class UploadView extends GetView<UploadController> {
  const UploadView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Upload Resume')),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          children: [
            Expanded(
              child: Obx(() {
                if (controller.pickedFile.value == null) {
                  return Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.upload_file, size: 64, color: Colors.grey),
                        const SizedBox(height: 16),
                        ElevatedButton(
                          onPressed: controller.pickFile,
                          child: const Text('Select PDF Resume'),
                        ),
                      ],
                    ),
                  );
                } else {
                  return Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.picture_as_pdf, size: 64, color: Colors.red),
                        const SizedBox(height: 16),
                        Text(controller.pickedFile.value!.path.split(Platform.pathSeparator).last,
                          textAlign: TextAlign.center,
                          style: Theme.of(context).textTheme.titleMedium),
                        const SizedBox(height: 8),
                        TextButton(
                          onPressed: controller.pickFile,
                          child: const Text('Change File'),
                        )
                      ],
                    ),
                  );
                }
              }),
            ),
            Obx(() { 
               if (controller.errorMessage.value.isNotEmpty) {
                 return Padding(
                   padding: const EdgeInsets.only(bottom: 16.0),
                   child: Text(controller.errorMessage.value, style: TextStyle(color: Theme.of(context).colorScheme.error)),
                 );
               }
               return const SizedBox.shrink();
            }),
            Obx(() => SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: (controller.pickedFile.value != null && !controller.isLoading.value) 
                  ? controller.processAndContinue 
                  : null,
                child: controller.isLoading.value 
                  ? const CircularProgressIndicator.adaptive(backgroundColor: Colors.white)
                  : const Text('Next'),
              ),
            )),
          ],
        ),
      ),
    );
  }
}
