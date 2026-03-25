import 'package:labolsitadetrabajo/src/domain/models/Role.dart';

class User {
  int? id;
  String nombres;
  String apellidos;
  String ci;
  String? imagen;
  String email;
  String? clave;
  String celular;
  List<Role>? roles;

  User({
    this.id,
    required this.nombres,
    required this.apellidos,
    required this.ci,
    this.imagen,
    required this.email,
    this.clave,
    required this.celular,
    this.roles,
  });

  factory User.fromJson(Map<String, dynamic> json) => User(
        id: json["id"],
        nombres: json["nombres"],
        apellidos: json["apellidos"],
        ci: json["ci"],
        imagen: json["imagen"],
        email: json["email"],
        clave: json["clave"],
        celular: json["celular"],
        roles: json["roles"] != null ? List<Role>.from(json["roles"].map((x) => Role.fromJson(x))) : [],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "nombres": nombres,
        "apellidos": apellidos,
        "ci": ci,
        "imagen": imagen,
        "email": email,
        "clave": clave,
        "celular": celular,
        "roles": roles != null ? List<dynamic>.from(roles!.map((x) => x.toJson())) : [],
      };
}
