import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:http_parser/http_parser.dart';
import 'package:labolsitadetrabajo/src/data/api/ApiConfig.dart';
import 'package:labolsitadetrabajo/src/domain/models/Habilidad.dart';
import 'package:labolsitadetrabajo/src/domain/models/RespOtherPerfil.dart';
import 'package:labolsitadetrabajo/src/domain/models/RespPerfil.dart';
import 'package:labolsitadetrabajo/src/domain/models/ResponseStatus.dart';
import 'package:labolsitadetrabajo/src/domain/models/User.dart';
import 'package:labolsitadetrabajo/src/domain/utils/ListToString.dart';
import 'package:labolsitadetrabajo/src/domain/utils/Resource.dart';
import 'dart:io';
import 'package:path/path.dart';

class UsersService {
  Future<String> token;
  UsersService(this.token);

  Future<Resource<User>> update(int id, User user) async {
    try {
      Uri url = Uri.http(ApiConfig.API_PROJECT, '/api/usuarios/$id');
      Map<String, String> headers = {
        'Content-type': 'application/json',
        'Authorization': await token
      };
      String body = json.encode({
        'nombres': user.nombres,
        'apellidos': user.apellidos,
        'celular': user.celular,
        'ci': user.ci,
        'email': user.email,
      });
      final response = await http.put(url, headers: headers, body: body);
      final data = json.decode(response.body);
      if (response.statusCode == 200 || response.statusCode == 201) {
        User userResponse = User.fromJson(data);
        return Success(userResponse);
      } else {
        return ErrorData(listToString(data['message']));
      }
    } catch (e) {
      print("Erros: $e");
      return ErrorData(e.toString());
    }
  }

  Future<Resource<User>> updateImage(int id, User user, File file) async {
    try {
      Uri url = Uri.http(ApiConfig.API_PROJECT, '/api/usuarios/$id');
      final request = http.MultipartRequest("POST", url);
      request.headers['Authorization'] = await token;
      // request.headers['Content-Type'] = 'multipart/form-data';
      request.files.add(
        http.MultipartFile(
          'file',
          http.ByteStream(file.openRead().cast()),
          await file.length(),
          filename: basename(file.path),
          contentType: MediaType('image', '*'),
        ),
      );
      request.fields['nombres'] = user.nombres;
      request.fields['apellidos'] = user.apellidos;
      request.fields['celular'] = user.celular;
      request.fields['ci'] = user.ci;
      request.fields['email'] = user.email;
      request.fields['_method'] = "PUT";
      final response = await request.send();
      final data = json.decode(await response.stream.transform(utf8.decoder).first);
      print(data);
      if (response.statusCode == 200 || response.statusCode == 201) {
        User userResponse = User.fromJson(data);
        return Success(userResponse);
      } else {
        return ErrorData(listToString(data['message']));
      }
    } catch (e) {
      print("Erros: $e");
      return ErrorData(e.toString());
    }
  }

  Future<Resource<ResponseStatus>> updateworker(String descripcion, List<Datum> habilidades) async {
    try {
      Uri url = Uri.http(ApiConfig.API_PROJECT, '/api/perfiltrabajador/update');
      Map<String, String> headers = {
        'Content-type': 'application/json',
        'Authorization': await token
      };
      String body = json.encode({
        'descripcion': descripcion,
        'lista': habilidades,
      });
      final response = await http.post(url, headers: headers, body: body);
      final data = json.decode(response.body);
      if (response.statusCode == 200 || response.statusCode == 201) {
        ResponseStatus userResponse = ResponseStatus.fromJson(data);
        return Success(userResponse);
      } else {
        return ErrorData(listToString(data['message']));
      }
    } catch (e) {
      print("Erros: $e");
      return ErrorData(e.toString());
    }
  }

  Future<Resource<RespPerfil>> getPerfil() async {
    try {
      Uri url = Uri.http(ApiConfig.API_PROJECT, '/api/perfiltrabajador');
      Map<String, String> headers = {
        'Content-type': 'application/json',
        'Authorization': await token
      };
      final response = await http.get(url, headers: headers);
      final data = json.decode(response.body);
      if (response.statusCode == 200 || response.statusCode == 201) {
        RespPerfil response = RespPerfil.fromJson(data);
        return Success(response);
      } else {
        return ErrorData(listToString(data['message']));
      }
    } catch (e) {
      print("Erros s: $e");
      return ErrorData(e.toString());
    }
  }

  Future<Resource<RespOtherPerfil>> getOtherPerfil(int id) async {
    try {
      Uri url = Uri.http(ApiConfig.API_PROJECT, '/api/perfiltrabajador/$id');
      Map<String, String> headers = {
        'Content-type': 'application/json',
        'Authorization': await token
      };
      final response = await http.get(url, headers: headers);
      final data = json.decode(response.body);
      if (response.statusCode == 200 || response.statusCode == 201) {
        RespOtherPerfil response = RespOtherPerfil.fromJson(data);
        return Success(response);
      } else {
        return ErrorData(listToString(data['message']));
      }
    } catch (e) {
      print("Erros s: $e");
      return ErrorData(e.toString());
    }
  }

  Future<Resource<ResponseStatus>> postReset(String email) async {
    try {
      Uri url = Uri.http(ApiConfig.API_PROJECT, '/api/usuarios/reset');
      Map<String, String> headers = {
        'Content-type': 'application/json',
        'Authorization': await token
      };
      String body = json.encode({
        'email': email,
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
      print("Erros: $e");
      return ErrorData(e.toString());
    }
  }

  Future<Resource<ResponseStatus>> postValid(String email, String tok) async {
    try {
      Uri url = Uri.http(ApiConfig.API_PROJECT, '/api/usuarios/code');
      Map<String, String> headers = {
        'Content-type': 'application/json',
        'Authorization': await token
      };
      String body = json.encode({
        'email': email,
        'token': tok,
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
      print("Erros: $e");
      return ErrorData(e.toString());
    }
  }

  Future<Resource<ResponseStatus>> postresetPass(String email, String tok, String pass) async {
    try {
      Uri url = Uri.http(ApiConfig.API_PROJECT, '/api/usuarios/resetpass');
      Map<String, String> headers = {
        'Content-type': 'application/json',
        'Authorization': await token
      };
      String body = json.encode({'email': email, 'token': tok, 'password': pass});
      final response = await http.post(url, headers: headers, body: body);
      final data = json.decode(response.body);
      if (response.statusCode == 200 || response.statusCode == 201) {
        ResponseStatus response = ResponseStatus.fromJson(data);
        return Success(response);
      } else {
        return ErrorData(listToString(data['message']));
      }
    } catch (e) {
      print("Erros: $e");
      return ErrorData(e.toString());
    }
  }

  Future<Resource<ResponseStatus>> postPublicidad(
      String fecha, File file, String titulo, String link) async {
    try {
      Uri url = Uri.http(ApiConfig.API_PROJECT, '/api/publicidad/store');
      final request = http.MultipartRequest("POST", url);
      request.headers['Authorization'] = await token;
      // request.headers['Content-Type'] = 'multipart/form-data';
      request.files.add(
        http.MultipartFile(
          'file',
          http.ByteStream(file.openRead().cast()),
          await file.length(),
          filename: basename(file.path),
          contentType: MediaType('image', '*'),
        ),
      );
      request.fields['fecha'] = fecha;
      request.fields['titulo'] = titulo;
      request.fields['link'] = link;
      request.fields['_method'] = "POST";
      final response = await request.send();
      final data = json.decode(await response.stream.transform(utf8.decoder).first);
      if (response.statusCode == 200 || response.statusCode == 201) {
        ResponseStatus response = ResponseStatus.fromJson(data);
        return Success(response);
      } else {
        return ErrorData(listToString(data['message']));
      }
    } catch (e) {
      print("Erros: $e");
      return ErrorData(e.toString());
    }
  }
}
