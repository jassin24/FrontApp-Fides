import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:labolsitadetrabajo/src/data/api/ApiConfig.dart';
import 'package:labolsitadetrabajo/src/domain/models/AuthResponse.dart';
import 'package:labolsitadetrabajo/src/domain/models/User.dart';
import 'package:labolsitadetrabajo/src/domain/utils/ListToString.dart';
import 'package:labolsitadetrabajo/src/domain/utils/Resource.dart';

class Authservice {
  Future<Resource<AuthResponse>> login(String email, String clave) async {
    try {
      Uri url = Uri.http(ApiConfig.API_PROJECT, '/api/auth/login');
      Map<String, String> header = {'Content-Type': "application/json"};
      String body = json.encode({'email': email, 'clave': clave});
      final response = await http.post(url, headers: header, body: body);
      final data = json.decode(response.body);
      if (response.statusCode == 200 || response.statusCode == 201) {
        AuthResponse authResponse = AuthResponse.fromJson(data);
        return Success(authResponse);
      } else {
        return ErrorData(listToString(data['message']));
      }
    } catch (e) {
      print("error: $e");
      return ErrorData(e.toString());
    }
  }

  Future<Resource<AuthResponse>> register(User user) async {
    try {
      Uri url = Uri.http(ApiConfig.API_PROJECT, '/api/auth/register');
      Map<String, String> header = {'Content-Type': "application/json"};
      String body = json.encode(user);
      final response = await http.post(url, headers: header, body: body);
      final data = json.decode(response.body);
      print(data);
      if (response.statusCode == 200 || response.statusCode == 201) {
        AuthResponse authResponse = AuthResponse.fromJson(data);
        return Success(authResponse);
      } else {
        return ErrorData(listToString(data['message']));
      }
    } catch (e) {
      print("error: $e");
      return ErrorData(e.toString());
    }
  }
}
