import 'package:labolsitadetrabajo/src/data/dataSource/local/SharedPref.dart';
import 'package:labolsitadetrabajo/src/data/dataSource/remote/services/AuthService.dart';
import 'package:labolsitadetrabajo/src/domain/models/AuthResponse.dart';
import 'package:labolsitadetrabajo/src/domain/models/User.dart';
import 'package:labolsitadetrabajo/src/domain/repository/AuthRepository.dart';
import 'package:labolsitadetrabajo/src/domain/utils/Resource.dart';

class Authrepositoryimplementation implements Authrepository {
  Authservice authservice;
  SharedPref sharedPref;
  Authrepositoryimplementation(this.authservice, this.sharedPref);

  @override
  Future<Resource<AuthResponse>> login(String email, String clave) {
    return authservice.login(email, clave);
  }

  @override
  Future<Resource<AuthResponse>> register(User user) {
    return authservice.register(user);
  }

  @override
  Future<void> saveUserSession(AuthResponse authresponse) async {
    sharedPref.save("user", authresponse.toJson());
  }

  @override
  Future<AuthResponse?> getUserSession() async {
    final data = await sharedPref.read("user");
    if (data != null) {
      AuthResponse authResponse = AuthResponse.fromJson(data);
      return authResponse;
    }
    return null;
  }

  @override
  Future<void> saveFirstUse() async {
    sharedPref.save("firstuse", true);
  }

  @override
  Future<bool?> getFirstUse() async {
    final data = await sharedPref.read("firstuse");
    if (data != null) {
      bool authResponse = data as bool;
      return authResponse;
    }
    return null;
  }

  @override
  Future<bool> logout() async {
    return await sharedPref.remove('user');
  }
}
