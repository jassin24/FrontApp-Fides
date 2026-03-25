import 'dart:io';

import 'package:labolsitadetrabajo/src/domain/models/Habilidad.dart';
import 'package:labolsitadetrabajo/src/domain/models/RespOtherPerfil.dart';
import 'package:labolsitadetrabajo/src/domain/models/RespPerfil.dart';
import 'package:labolsitadetrabajo/src/domain/models/ResponseStatus.dart';
import 'package:labolsitadetrabajo/src/domain/models/User.dart';
import 'package:labolsitadetrabajo/src/domain/utils/Resource.dart';

abstract class UsersRepository {
  Future<Resource<User>> update(int id, User user, File? file);
  Future<Resource<ResponseStatus>> updateworker(String descripcion, List<Datum> lista);
  Future<Resource<RespPerfil>> getPerfil();
  Future<Resource<RespOtherPerfil>> getOtherPerfil(int id);
  Future<Resource<ResponseStatus>> postReset(String email);
  Future<Resource<ResponseStatus>> postValid(String email, String token);
  Future<Resource<ResponseStatus>> postresetPass(String email, String token, String pass);
  Future<Resource<ResponseStatus>> postPublicidad(
      String fecha, File file, String titulo, String link);
}
