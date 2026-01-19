import 'dart:convert';
import 'package:http/http.dart' as http;

class AiService {
  static const String _endpoint =
      "https://staging-angkatan.fossy.my.id/ai/generate";

  Future<String> sendMessage(String prompt) async {
    final response = await http.post(
      Uri.parse(_endpoint),
      headers: {'Content-Type': 'application/json', 'Authorization': ''},
      body: jsonEncode({"message": prompt}),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return data['reply'];
    } else {
      throw Exception('Sorry bang BEnya rusak');
    }
  }
}
