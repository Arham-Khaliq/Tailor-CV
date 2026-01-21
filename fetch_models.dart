import 'dart:convert';
import 'package:http/http.dart' as http;

void main() async {
  final apiKey = 'AIzaSyApL_zBssi4DslH_mmL06l_3p4xTVtEHMI'; 
  final url = Uri.parse("https://generativelanguage.googleapis.com/v1beta/models?key=$apiKey");
  
  try {
    final response = await http.get(url);
    if (response.statusCode == 200) {
      final json = jsonDecode(response.body);
      final models = json['models'] as List;
      print("Found ${models.length} models:");
      for (var m in models) {
        if (m['name'].toString().contains('gemini')) {
             print("- ${m['name']}");
        }
      }
    } else {
      print("Error: ${response.statusCode} - ${response.body}");
    }
  } catch (e) {
    print("Exception: $e");
  }
}
