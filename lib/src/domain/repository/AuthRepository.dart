import 'package:labolsitadetrabajo/src/domain/models/AuthResponse.dart';
import 'package:labolsitadetrabajo/src/domain/models/User.dart';
import 'package:labolsitadetrabajo/src/domain/utils/Resource.dart';

abstract class Authrepository {
  Future<Resource<AuthResponse>> login(String email, String clave);
  Future<Resource<AuthResponse>> register(User user);
  Future<void> saveUserSession(AuthResponse authresponse);
  Future<AuthResponse?> getUserSession();
  Future<void> saveFirstUse();
  Future<bool?> getFirstUse();
  Future<bool> logout();
}
