import 'dart:io';
import 'package:syncfusion_flutter_pdf/pdf.dart';

class PdfService {
  Future<String> extractText(File file) async {
    try {
      // Load the PDF document
      final PdfDocument document = PdfDocument(inputBytes: await file.readAsBytes());
      
      // Extract text
      String text = PdfTextExtractor(document).extractText();
      
      // Dispose the document
      document.dispose();
      
      return text;
    } catch (e) {
      throw Exception('Failed to extract text from PDF: $e');
    }
  }
}
