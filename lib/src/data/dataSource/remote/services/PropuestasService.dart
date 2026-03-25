import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:labolsitadetrabajo/src/data/api/ApiConfig.dart';
import 'package:labolsitadetrabajo/src/domain/models/RespPropuestas.dart';
import 'package:labolsitadetrabajo/src/domain/models/ResponseStatus.dart';
import 'package:labolsitadetrabajo/src/domain/utils/ListToString.dart';
import 'package:labolsitadetrabajo/src/domain/utils/Resource.dart';

class PropuestasService {
  Future<String> token;
  PropuestasService(this.token);
  Future<Resource<ResponseStatus>> create(String descripcion, String pago, int id) async {
    try {
      Uri url = Uri.http(ApiConfig.API_PROJECT, '/api/propuesta/store');
      Map<String, String> headers = {
        'Content-type': 'application/json',
        'Authorization': await token
      };
      var body = json.encode({
        'descripcion': descripcion,
        'pago': pago,
        'idtrabajo': id,
      });
      final response = await http.post(url, headers: headers, body: body);
      final data = json.decode(response.body);
      if (response.statusCode == 200 || response.statusCode == 201) {
        ResponseStatus response = ResponseStatus.fromJson(data);
        return Success(response);
      } else {
        return ErrorData(listToString(data['message']));
      }
    } catch (e) {
      print("Erros s: $e");
      return ErrorData(e.toString());
    }
  }

  Future<Resource<RespPropuestas>> getmostrar(int id) async {
    try {
      print("Servicio");
      final Map<String, String> queryParameters = {
        'id': id.toString(),
      };
      Uri url = Uri.http(ApiConfig.API_PROJECT, "/api/propuesta/mostrar", queryParameters);
      Map<String, String> headers = {
        'Content-type': 'application/json',
        'Authorization': await token
      };
      final response = await http.get(url, headers: headers);
      final data = json.decode(response.body);
      if (response.statusCode == 200 || response.statusCode == 201) {
        RespPropuestas response = RespPropuestas.fromJson(data);
        print(response);
        return Success(response);
      } else {
        return ErrorData(listToString(data['message']));
      }
    } catch (e) {
      return ErrorData(e.toString());
    }
  }
}
