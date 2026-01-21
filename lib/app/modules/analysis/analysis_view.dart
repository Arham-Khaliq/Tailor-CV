import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';
import 'package:percent_indicator/linear_percent_indicator.dart';
import 'package:google_fonts/google_fonts.dart';
import 'analysis_controller.dart';
import '../../data/models/analysis_result_model.dart';
import '../../../core/theme/app_colors.dart';

class AnalysisView extends GetView<AnalysisController> {
  const AnalysisView({super.key});

  @override
  Widget build(BuildContext context) {
    final result = controller.result;
    return Scaffold(
      appBar: AppBar(
        title: Text('Analysis Result', style: GoogleFonts.outfit(fontWeight: FontWeight.bold)),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new),
          onPressed: controller.onHome,
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Overall Score Card
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Theme.of(context).primaryColor, Theme.of(context).primaryColorDark],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(24),
                boxShadow: [
                  BoxShadow(color: Theme.of(context).primaryColor.withOpacity(0.3), blurRadius: 12, offset: const Offset(0, 6))
                ]
              ),
              child: Row(
                children: [
                   CircularPercentIndicator(
                    radius: 60.0,
                    lineWidth: 10.0,
                    percent: result.overallScore / 100,
                    center: Text(
                      "${result.overallScore.round()}", 
                      style: GoogleFonts.outfit(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.white)
                    ),
                    progressColor: Colors.white,
                    backgroundColor: Colors.white24,
                    circularStrokeCap: CircularStrokeCap.round,
                    animation: true,
                  ),
                  const SizedBox(width: 24),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Overall Score", style: GoogleFonts.inter(color: Colors.white70, fontSize: 14)),
                        const SizedBox(height: 4),
                        Text(
                          _getScoreMessage(result.overallScore), 
                          style: GoogleFonts.outfit(color: Colors.white, fontSize: 18, fontWeight: FontWeight.w600)
                        ),
                      ],
                    )
                  )
                ],
              ),
            ),
            const SizedBox(height: 32),
            
            // AI Strategic Advice
            Text("AI Career Coach", style: GoogleFonts.outfit(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Theme.of(context).brightness == Brightness.dark 
                    ? Colors.indigo.shade900.withOpacity(0.3) 
                    : Colors.indigo.shade50,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: Theme.of(context).brightness == Brightness.dark 
                      ? Colors.indigo.shade300.withOpacity(0.3) 
                      : Colors.indigo.shade100
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                   Row(children: [
                    Icon(Icons.auto_awesome, color: Theme.of(context).brightness == Brightness.dark ? Colors.indigo.shade200 : Colors.indigo), 
                    SizedBox(width: 8), 
                    Text("Strategic Advice", style: GoogleFonts.outfit(fontSize: 16, fontWeight: FontWeight.bold, color: Theme.of(context).brightness == Brightness.dark ? Colors.indigo.shade100 : Colors.indigo))
                  ]),
                  Divider(color: Theme.of(context).brightness == Brightness.dark ? Colors.indigo.shade200.withOpacity(0.2) : Colors.indigo.shade100, height: 24),
                  Obx(() {
                    if (controller.aiFeedback.isEmpty) {
                       return const Center(child: CircularProgressIndicator());
                    }
                    if (controller.aiFeedback.value.startsWith("Could not")) {
                       return Text(controller.aiFeedback.value, style: TextStyle(color: Theme.of(context).colorScheme.error));
                    }
                    return Text(
                      controller.aiFeedback.value, 
                      style: GoogleFonts.inter(
                        fontSize: 14, 
                        height: 1.5, 
                        color: Theme.of(context).textTheme.bodyMedium?.color
                      )
                    );
                  })
                ]
              )
            ),
            const SizedBox(height: 32),

            // Detailed Scores
            Text("Breakdown", style: GoogleFonts.outfit(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 16),
            _buildScoreRow("ATS Friendliness", result.atsScore, context),
            const SizedBox(height: 16),
            _buildScoreRow("Keyword Match", result.keywordMatchPercentage, context),
            const SizedBox(height: 32),
            
            // Tailor Button
            Center(
              child: Obx(() => ElevatedButton.icon(
                onPressed: controller.isGeneratingPdf.value ? null : controller.onGenerateTailoredResume,
                icon: controller.isGeneratingPdf.value 
                  ? Container(width: 24, height: 24, padding: const EdgeInsets.all(2.0), child: const CircularProgressIndicator(color: Colors.white, strokeWidth: 2)) 
                  : const Icon(Icons.auto_awesome),
                label: Text(
                  controller.isGeneratingPdf.value ? "Generating..." : "Generate Tailored Resume PDF",
                  style: GoogleFonts.inter(fontWeight: FontWeight.w600)
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.black87,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                  elevation: 0,
                ),
              )),
            ),
            const SizedBox(height: 32),
            
            const Divider(),
            const SizedBox(height: 16),
            
            Text("Missing Skills", style: GoogleFonts.outfit(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: result.missingSkills.map((skill) => Chip(
                label: Text(skill),
                backgroundColor: Theme.of(context).colorScheme.errorContainer.withOpacity(0.5),
                labelStyle: TextStyle(color: Theme.of(context).colorScheme.error, fontWeight: FontWeight.bold),
                side: BorderSide.none,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(50)),
              )).toList(),
            ),
            
            const SizedBox(height: 32),
             Text("Section Feedback", style: GoogleFonts.outfit(fontSize: 20, fontWeight: FontWeight.bold)),
             const SizedBox(height: 12),
            ...result.sectionFeedback.map((feedback) => Container(
              margin: const EdgeInsets.only(bottom: 12),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Theme.of(context).cardColor,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Theme.of(context).dividerColor),
              ),
              child: Row(
                children: [
                   Container(
                     padding: const EdgeInsets.all(8),
                     decoration: BoxDecoration(
                       color: (feedback.status == "Good" ? Colors.green : Colors.orange).withOpacity(0.1),
                       shape: BoxShape.circle,
                     ),
                     child: Icon(
                      feedback.status == "Good" ? Icons.check : Icons.warning_amber_rounded,
                      color: feedback.status == "Good" ? Colors.green : Colors.orange,
                      size: 20,
                    ),
                   ),
                   const SizedBox(width: 16),
                   Expanded(
                     child: Column(
                       crossAxisAlignment: CrossAxisAlignment.start,
                       children: [
                         Text(feedback.sectionName, style: GoogleFonts.inter(fontWeight: FontWeight.bold)),
                         const SizedBox(height: 4),
                         Text(feedback.message, style: GoogleFonts.inter(color: Colors.grey.shade600, fontSize: 13)),
                       ],
                     ),
                   )
                ],
              ),
            )).toList(),
          ],
        ),
      ),
    );
  }

  String _getScoreMessage(double score) {
    if (score >= 80) return "Excellent! Ready to apply.";
    if (score >= 60) return "Good, but needs polish.";
    return "Needs significant improvement.";
  }

  Widget _buildScoreRow(String label, double score, BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(label, style: GoogleFonts.inter(fontWeight: FontWeight.w500)),
            Text("${score.round()}%", style: GoogleFonts.inter(fontWeight: FontWeight.bold)),
          ],
        ),
        const SizedBox(height: 8),
        LinearPercentIndicator(
          lineHeight: 10.0,
          percent: score / 100,
          progressColor: _getScoreColor(score),
          backgroundColor: Colors.grey.shade100,
          barRadius: const Radius.circular(5),
          animation: true,
          padding: EdgeInsets.zero,
        ),
      ],
    );
  }

  Color _getScoreColor(double score) {
    if (score >= 80) return Colors.green;
    if (score >= 50) return Colors.orange;
    return Colors.red;
  }
}
