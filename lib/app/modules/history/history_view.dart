import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:google_fonts/google_fonts.dart';
import 'history_controller.dart';
import '../../data/models/analysis_result_model.dart';

class HistoryView extends GetView<HistoryController> {
  const HistoryView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Analysis History',
          style: GoogleFonts.outfit(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new),
          onPressed: () => Get.back(),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.delete_outline),
            onPressed: () {
              Get.defaultDialog(
                title: "Clear History",
                titleStyle: GoogleFonts.outfit(fontWeight: FontWeight.bold),
                middleText: "Are you sure you want to delete all history?",
                middleTextStyle: GoogleFonts.inter(),
                textConfirm: "Delete",
                textCancel: "Cancel",
                confirmTextColor: Colors.white,
                onConfirm: () {
                  controller.clearHistory();
                  Get.back();
                },
                onCancel: () {},
                buttonColor: Colors.redAccent,
              );
            },
          )
        ],
      ),
      body: Obx(() {
        if (controller.history.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.history_toggle_off, size: 60, color: Colors.grey.shade300),
                const SizedBox(height: 16),
                Text(
                  "No analysis history yet.",
                  style: GoogleFonts.inter(fontSize: 16, color: Colors.grey),
                ),
              ],
            ),
          );
        }

        // ✅ Corrected ListView
        return ListView.separated(
          padding: const EdgeInsets.all(16),
          itemCount: controller.history.length,
          separatorBuilder: (context, index) => const SizedBox(height: 12),
          itemBuilder: (context, index) {
            final item = controller.history[index];
            return _buildHistoryCard(context, item);
          },
        );
      }),
    );
  }

  Widget _buildHistoryCard(BuildContext context, dynamic item) {
    // Determine color based on score
    Color scoreColor = Colors.red;
    if (item.overallScore >= 80) scoreColor = Colors.green;
    else if (item.overallScore >= 50) scoreColor = Colors.orange;

    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      shadowColor: Colors.black12,
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: () => controller.viewAnalysis(item),
        onLongPress: () {
          Get.defaultDialog(
            title: "Delete Analysis",
            titleStyle: GoogleFonts.outfit(fontWeight: FontWeight.bold),
            middleText: "Delete this analysis record?",
            middleTextStyle: GoogleFonts.inter(),
            textConfirm: "Delete",
            textCancel: "Cancel",
            confirmTextColor: Colors.white,
            onConfirm: () {
              controller.deleteAnalysis(item.id);
              Get.back();
            },
            onCancel: () {},
            buttonColor: Colors.redAccent,
          );
        },
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  color: scoreColor.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: Text(
                    "${item.overallScore.round()}",
                    style: GoogleFonts.outfit(
                      color: scoreColor,
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.jobDescription.roleTitle.isNotEmpty
                          ? item.jobDescription.roleTitle
                          : "Unknown Role",
                      style: GoogleFonts.inter(fontWeight: FontWeight.bold, fontSize: 16),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      DateFormat.yMMMd().add_jm().format(item.analysisDate),
                      style: GoogleFonts.inter(color: Colors.grey, fontSize: 12),
                    ),
                  ],
                ),
              ),
              const Icon(Icons.arrow_forward_ios, size: 14, color: Colors.grey),
            ],
          ),
        ),
      ),
    );
  }
}
