import 'resume_model.dart';
import 'job_description_model.dart';

class AnalysisResultModel {
  final String id;
  final ResumeModel resume;
  final JobDescriptionModel jobDescription;
  final double overallScore; // 0-100
  final double atsScore; // 0-100
  final double keywordMatchPercentage; // 0-100
  final List<String> missingSkills;
  final List<String> suggestedKeywords;
  final List<SectionFeedback> sectionFeedback;
  final String? aiFeedback;
  final DateTime analysisDate;

  AnalysisResultModel({
    required this.id,
    required this.resume,
    required this.jobDescription,
    required this.overallScore,
    required this.atsScore,
    required this.keywordMatchPercentage,
    required this.missingSkills,
    required this.suggestedKeywords,
    required this.sectionFeedback,
    this.aiFeedback,
    required this.analysisDate,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'resume': resume.toJson(),
      'jobDescription': jobDescription.toJson(),
      'overallScore': overallScore,
      'atsScore': atsScore,
      'keywordMatchPercentage': keywordMatchPercentage,
      'missingSkills': missingSkills,
      'suggestedKeywords': suggestedKeywords,
      'sectionFeedback': sectionFeedback.map((e) => e.toJson()).toList(),
      'aiFeedback': aiFeedback,
      'analysisDate': analysisDate.toIso8601String(),
    };
  }

  factory AnalysisResultModel.fromJson(Map<String, dynamic> json) {
    return AnalysisResultModel(
      id: json['id'],
      resume: ResumeModel.fromJson(Map<String, dynamic>.from(json['resume'])),
      jobDescription: JobDescriptionModel.fromJson(Map<String, dynamic>.from(json['jobDescription'])),
      overallScore: json['overallScore'],
      atsScore: json['atsScore'],
      keywordMatchPercentage: json['keywordMatchPercentage'],
      missingSkills: List<String>.from(json['missingSkills']),
      suggestedKeywords: List<String>.from(json['suggestedKeywords']),
      sectionFeedback: (json['sectionFeedback'] as List).map((e) => SectionFeedback.fromJson(Map<String, dynamic>.from(e))).toList(),
      aiFeedback: json['aiFeedback'],
      analysisDate: DateTime.parse(json['analysisDate']),
    );
  }
}

class SectionFeedback {
  final String sectionName; // e.g., "Skills", "Experience"
  final String status; // "Good", "Weak", "Missing"
  final String message;
  final List<String> improvements;

  SectionFeedback({
    required this.sectionName,
    required this.status,
    required this.message,
    this.improvements = const [],
  });

  Map<String, dynamic> toJson() {
    return {
      'sectionName': sectionName,
      'status': status,
      'message': message,
      'improvements': improvements,
    };
  }

  factory SectionFeedback.fromJson(Map<String, dynamic> json) {
    return SectionFeedback(
      sectionName: json['sectionName'],
      status: json['status'],
      message: json['message'],
      improvements: List<String>.from(json['improvements']),
    );
  }
}
