import 'package:google_generative_ai/google_generative_ai.dart';
import 'dart:io';

Future<void> main() async {
  // Using the key from your file
  final apiKey = 'AIzaSyApL_zBssi4DslH_mmL06l_3p4xTVtEHMI'; 
  final model = GenerativeModel(model: 'gemini-pro', apiKey: apiKey);

  print('Listing available models for this API key...');
  try {
    // There isn't a direct listModels method on GenerativeModel instance easily accessible 
    // without the model itself working in some SDK versions, but let's try a different approach.
    // Actually the Dart SDK might not expose listModels easily in the high level client.
    
    // We will try a few common model names and see which one doesn't throw "Not Found".
    final candidates = [
        'gemini-1.5-flash',
        'gemini-1.5-pro',
        'gemini-1.0-pro',
        'gemini-pro',
        'gemini-1.5-flash-latest',
        'gemini-1.5-pro-latest'
    ];

    for (var m in candidates) {
        stdout.write('Testing $m ... ');
        try {
            final testModel = GenerativeModel(model: m, apiKey: apiKey);
            final response = await testModel.generateContent([Content.text('Hello')]);
            print('SUCCESS! ✅');
        } catch (e) {
            print('FAILED ❌ (${e.toString().split("\n").first})');
        }
    }

  } catch (e) {
    print('Error: $e');
  }
}
