import 'dart:convert';
import 'package:http/http.dart' as http;
class ApiService {
  static const String baseUrl = "https://e55be0d316ba.ngrok-free.app";

  static const String login = "$baseUrl/api/auth/v1/signin";
  static const String signUp = "$baseUrl/api/auth/v1/signup";
  static const String roles = "$baseUrl/api/auth/v1/roles";
  static const String createclass = "$baseUrl/api/v1/classes/create";
  static const String classrecords = "$baseUrl/api/v1/classes/all/records";
  static const String addstudent = "$baseUrl/api/v1/students/create";
}



class HttpHelper{
  static const String _baseUrl = 'https://your-api-base-url.com';

  // Helper Method to make a GET request
  static Future<Map<String,dynamic>> get(String endpoint) async{
    final response = await http.get(Uri.parse('$_baseUrl/$endpoint'));
    return _handleResponse(response);
  }

  // Helper method to make a POST request
  static Future<Map<String,dynamic>> post(String endpoint, dynamic data) async{
    final response = await http.post(
      Uri.parse('$_baseUrl/$endpoint'),
      headers: {'Content-Type' : 'application/json'},
      body: json.encode(data),
    );
    return _handleResponse(response);
  }

  // Helper method to make a PUT request
  static Future<Map<String,dynamic>> put(String endpoint, dynamic data) async{
    final response = await http.put(
      Uri.parse('$_baseUrl/$endpoint'),
      headers: {'Content-Type': 'application/json'},
      body: json.encode(data),
    );
    return _handleResponse(response);
  }

  // Helper method to make a DELETE request
  static Future<Map<String,dynamic>> delete(String endpoint) async{
    final response = await http.delete(
        Uri.parse('$_baseUrl/$endpoint')
    );
    return _handleResponse(response);
  }

  // Handle the HTTP response
  static Map<String,dynamic> _handleResponse(http.Response response){
    if(response.statusCode == 200){
      return json.decode(response.body);
    } else {
      throw Exception('Failed to load data: ${response.statusCode}');
    }
  }
}