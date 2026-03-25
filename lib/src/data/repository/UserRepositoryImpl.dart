import 'dart:io';

import 'package:labolsitadetrabajo/src/data/dataSource/remote/services/UsersService.dart';
import 'package:labolsitadetrabajo/src/domain/models/Habilidad.dart';
import 'package:labolsitadetrabajo/src/domain/models/RespOtherPerfil.dart';
import 'package:labolsitadetrabajo/src/domain/models/RespPerfil.dart';
import 'package:labolsitadetrabajo/src/domain/models/ResponseStatus.dart';
import 'package:labolsitadetrabajo/src/domain/models/User.dart';
import 'package:labolsitadetrabajo/src/domain/repository/UsersRepository.dart';
import 'package:labolsitadetrabajo/src/domain/utils/Resource.dart';

class UserRepositoryImpl implements UsersRepository {
  UsersService usersService;
  UserRepositoryImpl(this.usersService);
  @override
  Future<Resource<User>> update(int id, User user, File? file) {
    if (file == null) {
      return usersService.update(id, user);
    }
    return usersService.updateImage(id, user, file);
  }

  @override
  Future<Resource<ResponseStatus>> updateworker(String descripcion, List<Datum> lista) {
    return usersService.updateworker(descripcion, lista);
  }

  @override
  Future<Resource<RespPerfil>> getPerfil() {
    return usersService.getPerfil();
  }

  @override
  Future<Resource<RespOtherPerfil>> getOtherPerfil(int id) {
    return usersService.getOtherPerfil(id);
  }

  @override
  Future<Resource<ResponseStatus>> postReset(String email) {
    return usersService.postReset(email);
  }

  @override
  Future<Resource<ResponseStatus>> postValid(String email, String tok) {
    return usersService.postValid(email, tok);
  }

  @override
  Future<Resource<ResponseStatus>> postresetPass(String email, String tok, String pass) {
    return usersService.postresetPass(email, tok, pass);
  }

  @override
  Future<Resource<ResponseStatus>> postPublicidad(
      String fecha, File file, String titulo, String link) {
    return usersService.postPublicidad(fecha, file, titulo, link);
  }
}
