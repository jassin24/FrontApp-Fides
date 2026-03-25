import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:labolsitadetrabajo/src/data/api/ApiConfig.dart';
import 'package:labolsitadetrabajo/src/domain/models/Habilidad.dart';
import 'package:labolsitadetrabajo/src/domain/models/RespPublicidad.dart';
import 'package:labolsitadetrabajo/src/domain/models/ResponseStatus.dart';
import 'package:labolsitadetrabajo/src/domain/models/RecentJobs.dart';
import 'package:labolsitadetrabajo/src/domain/utils/ListToString.dart';
import 'package:labolsitadetrabajo/src/domain/utils/Resource.dart';

class TrabajoService {
  Future<String> token;
  TrabajoService(this.token);

  Future<Resource<ResponseStatus>> create(Trabajo trabajo, List<Datum> habilidades) async {
    try {
      Uri url = Uri.http(ApiConfig.API_PROJECT, '/api/trabajos/store');
      Map<String, String> headers = {
        'Content-type': 'application/json',
        'Authorization': await token
      };
      var body = json.encode({
        'encabezado': trabajo.encabezado,
        'descripcion': trabajo.descripcion,
        'fecha_limite':
            "${trabajo.fecha_limite.year}-${trabajo.fecha_limite.month}-${trabajo.fecha_limite.day}",
        'contactar': trabajo.contactar,
        'experiencia': trabajo.experiencia,
        'pago': trabajo.pago,
        'habilidades': habilidades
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

  Future<Resource<ResponseStatus>> valoracion(
      int id, double comunicacion, double puntualidad, double honestidad) async {
    try {
      Uri url = Uri.http(ApiConfig.API_PROJECT, '/api/trabajos/valoracion/$id');
      Map<String, String> headers = {
        'Content-type': 'application/json',
        'Authorization': await token
      };
      var body = json.encode({
        'comunicacion': comunicacion,
        'puntualidad': puntualidad,
        'honestidad': honestidad,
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

  Future<Resource<ResponseStatus>> asignar(int idtrabajo, int iduser) async {
    try {
      Uri url = Uri.http(ApiConfig.API_PROJECT, '/api/trabajos/asignar/$idtrabajo');
      Map<String, String> headers = {
        'Content-type': 'application/json',
        'Authorization': await token
      };
      var body = json.encode({
        'iduser': iduser,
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

  Future<Resource<Habilidad>> getHabilidades() async {
    try {
      Uri url = Uri.http(ApiConfig.API_PROJECT, '/api/habilidades');
      Map<String, String> headers = {
        'Content-type': 'application/json',
        'Authorization': await token
      };
      final response = await http.get(url, headers: headers);
      final data = json.decode(response.body);
      if (response.statusCode == 200 || response.statusCode == 201) {
        Habilidad response = Habilidad.fromJson(data);
        return Success(response);
      } else {
        return ErrorData(listToString(data['message']));
      }
    } catch (e) {
      print("Erros s: $e");
      return ErrorData(e.toString());
    }
  }

  Future<Resource<RecentJobs>> getjobrecent() async {
    try {
      Uri url = Uri.http(ApiConfig.API_PROJECT, '/api/trabajos/recientes');
      Map<String, String> headers = {
        'Content-type': 'application/json',
        'Authorization': await token
      };
      final response = await http.get(url, headers: headers);
      final data = json.decode(response.body);
      if (response.statusCode == 200 || response.statusCode == 201) {
        RecentJobs response = RecentJobs.fromJson(data);
        return Success(response);
      } else {
        return ErrorData(listToString(data['message']));
      }
    } catch (e) {
      print("Erros s: $e");
      return ErrorData(e.toString());
    }
  }

  Future<Resource<RecentJobs>> getproxvencer() async {
    try {
      Uri url = Uri.http(ApiConfig.API_PROJECT, '/api/trabajos/proxvencer');
      Map<String, String> headers = {
        'Content-type': 'application/json',
        'Authorization': await token
      };
      final response = await http.get(url, headers: headers);
      final data = json.decode(response.body);
      if (response.statusCode == 200 || response.statusCode == 201) {
        RecentJobs response = RecentJobs.fromJson(data);
        return Success(response);
      } else {
        return ErrorData(listToString(data['message']));
      }
    } catch (e) {
      print("Erros s: $e");
      return ErrorData(e.toString());
    }
  }

  Future<Resource<RespPublicidad>> getpubactiva() async {
    try {
      Uri url = Uri.http(ApiConfig.API_PROJECT, '/api/publicidad/activas');
      Map<String, String> headers = {
        'Content-type': 'application/json',
        'Authorization': await token
      };
      final response = await http.get(url, headers: headers);
      final data = json.decode(response.body);
      if (response.statusCode == 200 || response.statusCode == 201) {
        RespPublicidad response = RespPublicidad.fromJson(data);
        return Success(response);
      } else {
        return ErrorData(listToString(data['message']));
      }
    } catch (e) {
      print("Erros s: $e");
      return ErrorData(e.toString());
    }
  }

  Future<Resource<ResponseStatus>> getsavejob(int id) async {
    try {
      Uri url = Uri.http(ApiConfig.API_PROJECT, "/api/trabajos/save/$id");
      Map<String, String> headers = {
        'Content-type': 'application/json',
        'Authorization': await token
      };
      final response = await http.get(url, headers: headers);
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

  Future<Resource<RecentJobs>> getsearchjobs(
      String search, List<Datum> lista, String experiencia, int page) async {
    try {
      var body = json.encode({
        'search': search,
        'lista': lista,
        'experiencia': experiencia,
        'page': page,
      });
      Uri url = Uri.http(ApiConfig.API_PROJECT, "/api/trabajos/search");
      Map<String, String> headers = {
        'Content-type': 'application/json',
        'Authorization': await token
      };
      final response = await http.post(url, headers: headers, body: body);
      final data = json.decode(response.body);
      if (response.statusCode == 200 || response.statusCode == 201) {
        RecentJobs response = RecentJobs.fromJson(data);
        return Success(response);
      } else {
        return ErrorData(listToString(data['message']));
      }
    } catch (e) {
      return ErrorData(e.toString());
    }
  }

  Future<Resource<RecentJobs>> getsavesjobs() async {
    try {
      Uri url = Uri.http(ApiConfig.API_PROJECT, "/api/trabajos/favoritos");
      Map<String, String> headers = {
        'Content-type': 'application/json',
        'Authorization': await token
      };
      final response = await http.get(url, headers: headers);
      final data = json.decode(response.body);
      if (response.statusCode == 200 || response.statusCode == 201) {
        RecentJobs response = RecentJobs.fromJson(data);
        return Success(response);
      } else {
        return ErrorData(listToString(data['message']));
      }
    } catch (e) {
      return ErrorData(e.toString());
    }
  }

  Future<Resource<RecentJobs>> getaleariojobs() async {
    try {
      Uri url = Uri.http(ApiConfig.API_PROJECT, "/api/trabajos/aleatorio");
      Map<String, String> headers = {
        'Content-type': 'application/json',
        'Authorization': await token
      };
      final response = await http.get(url, headers: headers);
      final data = json.decode(response.body);
      if (response.statusCode == 200 || response.statusCode == 201) {
        RecentJobs response = RecentJobs.fromJson(data);
        return Success(response);
      } else {
        return ErrorData(listToString(data['message']));
      }
    } catch (e) {
      return ErrorData(e.toString());
    }
  }

  Future<Resource<RecentJobs>> getjobspublicados() async {
    try {
      Uri url = Uri.http(ApiConfig.API_PROJECT, "/api/trabajos/publicaciones");
      Map<String, String> headers = {
        'Content-type': 'application/json',
        'Authorization': await token
      };
      final response = await http.get(url, headers: headers);
      final data = json.decode(response.body);
      if (response.statusCode == 200 || response.statusCode == 201) {
        RecentJobs response = RecentJobs.fromJson(data);
        return Success(response);
      } else {
        return ErrorData(listToString(data['message']));
      }
    } catch (e) {
      return ErrorData(e.toString());
    }
  }

  Future<Resource<RecentJobs>> getjobsasignados() async {
    try {
      Uri url = Uri.http(ApiConfig.API_PROJECT, "/api/trabajos/trabajosasignados");
      Map<String, String> headers = {
        'Content-type': 'application/json',
        'Authorization': await token
      };
      final response = await http.get(url, headers: headers);
      final data = json.decode(response.body);
      if (response.statusCode == 200 || response.statusCode == 201) {
        RecentJobs response = RecentJobs.fromJson(data);
        return Success(response);
      } else {
        return ErrorData(listToString(data['message']));
      }
    } catch (e) {
      return ErrorData(e.toString());
    }
  }

  Future<Resource<ResponseStatus>> delete(int id) async {
    try {
      Uri url = Uri.http(ApiConfig.API_PROJECT, '/api/trabajos/delete/$id');
      Map<String, String> headers = {
        'Content-type': 'application/json',
        'Authorization': await token
      };
      final response = await http.get(url, headers: headers);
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

  Future<Resource<ResponseStatus>> getcancel(int id) async {
    try {
      Uri url = Uri.http(ApiConfig.API_PROJECT, '/api/trabajos/cancelar/$id');
      Map<String, String> headers = {
        'Content-type': 'application/json',
        'Authorization': await token
      };
      final response = await http.get(url, headers: headers);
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

  Future<Resource<ResponseStatus>> getconfirmaciondelete(int id) async {
    try {
      Uri url = Uri.http(ApiConfig.API_PROJECT, '/api/trabajos/confirmacion/$id');
      Map<String, String> headers = {
        'Content-type': 'application/json',
        'Authorization': await token
      };
      final response = await http.get(url, headers: headers);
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

  Future<Resource<ResponseStatus>> completadoJob(int id) async {
    try {
      Uri url = Uri.http(ApiConfig.API_PROJECT, '/api/trabajos/completado/$id');
      Map<String, String> headers = {
        'Content-type': 'application/json',
        'Authorization': await token
      };
      final response = await http.get(url, headers: headers);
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
}
