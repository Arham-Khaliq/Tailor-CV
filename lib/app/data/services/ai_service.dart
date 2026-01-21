import 'package:google_generative_ai/google_generative_ai.dart';
import '../models/resume_model.dart';
import '../models/job_description_model.dart';

class AIService {
  // TODO: Replace with secure API Key handling
  static const String _apiKey = 'AIzaSyApL_zBssi4DslH_mmL06l_3p4xTVtEHMI';
  
  late final GenerativeModel _model;

  AIService() {
    _model = GenerativeModel(model: 'gemini-flash-latest', apiKey: _apiKey);
  }
  
  Future<String> generateTailoredResumeContent(ResumeModel resume, JobDescriptionModel job) async {
    final prompt = '''
    Act as an expert Resume Writer and Career Coach. 
    I will provide you with a Resume text and a Job Description. 
    Your goal is to rewrite the resume content to better match the job description while maintaining truthfulness.
    
    Target Job Role: ${job.roleTitle}
    Job Description: ${job.descriptionText}
    
    Original Resume Content:
    ${resume.textContent}
    
    Please provide the output in the following structured JSON format only (no markdown):
    {
      "summary": "Tailored professional summary...",
      "skills": ["Skill 1", "Skill 2", ...],
      "experience": [
        {
          "title": "Job Title",
          "company": "Company Name",
          "period": "Date Range",
          "bullets": ["Improved bullet point 1...", "Improved bullet point 2..."]
        }
      ],
      "projects": [
        {
           "name": "Project Name",
           "description": "Tailored description..."
        }
      ]
    }
    
    Focus on incorporating keywords from the job description and quantifying achievements.
    ''';

    try {
      final content = [Content.text(prompt)];
      final response = await _model.generateContent(content);
      return response.text ?? "Error: No response generated";
    } catch (e) {
      return "Error generating content: $e";
    }
  }

  Future<String> generateStrategicFeedback(String resumeText, String jobDescription) async {
    try {
      final prompt = """
      You are an expert Career Coach. Compare this resume to the job description.
      
      Resume:
      $resumeText
      
      Job Description:
      $jobDescription
      
      Provide a super concise strategic advice (maximum 2-3 sentences).
      Focus only on the single most important change they need to make to get this job.
      Keep it direct and punchy. No lists.
      """;

      final content = [Content.text(prompt)];
      final response = await _model.generateContent(content);
      return response.text ?? "Could not generate feedback.";
    } catch (e) {
      return "AI Feedback unavailable: $e";
    }
  }
}
