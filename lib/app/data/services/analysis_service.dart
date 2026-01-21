import 'package:uuid/uuid.dart';
import '../models/resume_model.dart';
import '../models/job_description_model.dart';
import '../models/analysis_result_model.dart';

class AnalysisService {
  final Uuid _uuid = const Uuid();

  Future<AnalysisResultModel> analyzeResume(
      ResumeModel resume, JobDescriptionModel jobDescription) async {
    // Simulate API delay
    await Future.delayed(const Duration(seconds: 2));

    final String resumeText = resume.textContent.toLowerCase();
    final String jobText = jobDescription.descriptionText.toLowerCase();

    // 1. Keyword Matching
    // Extract potential keywords from job description (naive approach: unique words > 4 chars)
    // Ideally this would be an AI task.
    final List<String> potentialKeywords = jobDescription.requiredSkills.isNotEmpty
        ? jobDescription.requiredSkills.map((e) => e.toLowerCase()).toList()
        : _extractKeywords(jobText);

    int matchCount = 0;
    List<String> missingSkills = [];

    for (var keyword in potentialKeywords) {
      if (resumeText.contains(keyword)) {
        matchCount++;
      } else {
        missingSkills.add(keyword);
      }
    }

    double keywordMatchPercentage = potentialKeywords.isEmpty
        ? 0
        : (matchCount / potentialKeywords.length) * 100;

    // 2. ATS Score (Heuristic)
    // Checks for standard sections
    double atsScore = 0;
    List<SectionFeedback> sectionFeedback = [];
    
    bool hasSkills = resumeText.contains('skill');
    bool hasExperience = resumeText.contains('experience') || resumeText.contains('work history');
    bool hasEducation = resumeText.contains('education');
    bool hasProjects = resumeText.contains('project');

    if (hasSkills) atsScore += 25;
    else sectionFeedback.add(SectionFeedback(sectionName: "Skills", status: "Missing", message: "Add a Skills section for better ATS parsing."));
    
    if (hasExperience) atsScore += 25;
    else sectionFeedback.add(SectionFeedback(sectionName: "Experience", status: "Missing", message: "Work Experience is crucial."));

    if (hasEducation) atsScore += 25;
    else sectionFeedback.add(SectionFeedback(sectionName: "Education", status: "Missing", message: "Education section is missing."));

    if (hasProjects) atsScore += 25;
    else sectionFeedback.add(SectionFeedback(sectionName: "Projects", status: "Weak", message: "Projects showcase practical skills. Consider adding them."));

    // 3. Overall Score
    double overallScore = (atsScore * 0.4) + (keywordMatchPercentage * 0.6);

    return AnalysisResultModel(
      id: _uuid.v4(),
      resume: resume,
      jobDescription: jobDescription,
      overallScore: overallScore,
      atsScore: atsScore,
      keywordMatchPercentage: keywordMatchPercentage,
      missingSkills: missingSkills,
      suggestedKeywords: missingSkills, // Suggest the missing ones
      sectionFeedback: sectionFeedback,
      analysisDate: DateTime.now(),
    );
  }

  List<String> _extractKeywords(String text) {
    // Helper to just grab some words if no explicit skills provided
    // This is very naive, in real app we'd use NLP or User Input for skills
    return text.split(RegExp(r'\s+'))
        .where((w) => w.length > 5) // filter short words
        .toSet() // unique
        .take(10) // take top 10 long words
        .toList();
  }
}
