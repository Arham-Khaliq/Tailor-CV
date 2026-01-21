# Resume Analyzer 📄🚀

A Flutter application designed to analyze resumes and provide AI-powered improvements tailored for specific job roles.

## Features ✨

- **Resume Upload**: Support for PDF resume uploads.
- **Text Extraction**: Automatically extracts text from uploaded resumes.
- **Job Matching**: Paste a job description to get tailored feedback.
- **Heuristic Analysis**:
  - Keyword matching percentage.
  - ATS (Applicant Tracking System) Friendliness score.
  - Overall Resume Score (0-100).
- **AI Suggestions**:
  - Identifies missing skills.
  - Provides section-wise feedback (Skills, Experience, Education, Projects).
- **History**: Local storage of previous analyses for quick access.
- **Modern UI**: Clean, professional design with Dark Mode support capability.

## Architecture 🏗️

The app follows a **Clean MVVM** architecture using **GetX** for state management and dependency injection.

### Folder Structure
```
lib/
├── app/
│   ├── bindings/          # Dependency injection
│   ├── data/
│   │   ├── models/        # Data models (Resume, Job, AnalysisResult)
│   │   └── services/      # Logic (PdfService, AnalysisService, StorageService)
│   ├── modules/           # Screens & Controllers (Home, Upload, JobInput, Analysis, History)
│   └── routes/            # Navigation routing
├── core/
│   └── theme/             # App styling & colors
└── main.dart              # Entry point
```

### Key Libraries 📦
- **Flutter**: UI Framework.
- **GetX**: State Management, DI, Navigation.
- **PdfText**: extracting text from PDFs.
- **Hive**: Local NoSQL database for history Storage.
- **Percent Indicator**: for visualizing scores.
- **Google Fonts**: for typography.

## Development 🛠️

This project was built with the assistance of **Google Antigravity IDE Agent**, ensuring:
- Strict adherence to SOLID principles.
- Clean and maintainable code structure.
- Implementation of scalable patterns.

## How to Run 🏃‍♂️

1. **Prerequisites**: Ensure Flutter SDK is installed.
2. **Install Dependencies**:
   ```bash
   flutter pub get
   ```
3. **Run App**:
   ```bash
   flutter run
   ```

## Future Improvements 🔮
- Integration with valid LLM API (Gemini/OpenAI) just replacing `AnalysisService` logic.
- Dark mode toggle implementation (Structure is ready).
- Export analysis report as PDF.

---
*Built with ❤️ and Flutter.*
