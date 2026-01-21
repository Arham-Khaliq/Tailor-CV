import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'job_input_controller.dart';

class JobInputView extends GetView<JobInputController> {
  const JobInputView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Job Description')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
             TextField(
              controller: controller.roleTitleController,
              decoration: const InputDecoration(
                labelText: 'Job Role (Optional)',
                hintText: 'e.g. Flutter Developer',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: TextField(
                controller: controller.jobTextController,
                maxLines: null,
                keyboardType: TextInputType.multiline,
                expands: true,
                textAlignVertical: TextAlignVertical.top,
                decoration: const InputDecoration(
                  labelText: 'Paste Job Description',
                  hintText: 'Copy and paste the full job description here...',
                  border: OutlineInputBorder(),
                  alignLabelWithHint: true,
                ),
              ),
            ),
            const SizedBox(height: 16),
            Obx(() => SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: controller.isLoading.value ? null : controller.analyze,
                child: controller.isLoading.value 
                  ? const CircularProgressIndicator.adaptive(backgroundColor: Colors.white)
                  : const Text('Analyze Resume'),
              ),
            )),
          ],
        ),
      ),
    );
  }
}
