import 'dart:convert';

import 'package:labolsitadetrabajo/src/domain/models/Empleador.dart';
import 'package:labolsitadetrabajo/src/domain/models/Trabajador.dart';

RespPerfil respPerfilFromJson(String str) => RespPerfil.fromJson(json.decode(str));

String respPerfilToJson(RespPerfil data) => json.encode(data.toJson());

class RespPerfil {
  final String status;
  final Trabajador trabajador;
  final Empleador empleador;

  RespPerfil({
    required this.status,
    required this.trabajador,
    required this.empleador,
  });

  factory RespPerfil.fromJson(Map<String, dynamic> json) => RespPerfil(
        status: json["status"],
        trabajador: Trabajador.fromJson(json["trabajador"]),
        empleador: Empleador.fromJson(json["empleador"]),
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "trabajador": trabajador.toJson(),
        "empleador": empleador.toJson(),
      };
}
