import 'dart:convert';

import 'package:labolsitadetrabajo/src/domain/models/Empleador.dart';
import 'package:labolsitadetrabajo/src/domain/models/Trabajador.dart';
import 'package:labolsitadetrabajo/src/domain/models/User.dart';

RespOtherPerfil respOtherPerfilFromJson(String str) => RespOtherPerfil.fromJson(json.decode(str));

String respOtherPerfilToJson(RespOtherPerfil data) => json.encode(data.toJson());

class RespOtherPerfil {
  final String status;
  final User user;
  final Trabajador trabajador;
  final Empleador empleador;

  RespOtherPerfil({
    required this.status,
    required this.user,
    required this.trabajador,
    required this.empleador,
  });

  factory RespOtherPerfil.fromJson(Map<String, dynamic> json) => RespOtherPerfil(
        status: json["status"],
        user: User.fromJson(json['user']),
        trabajador: Trabajador.fromJson(json["trabajador"]),
        empleador: Empleador.fromJson(json["empleador"]),
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "user": user.toJson(),
        "trabajador": trabajador.toJson(),
        "empleador": empleador.toJson(),
      };
}
