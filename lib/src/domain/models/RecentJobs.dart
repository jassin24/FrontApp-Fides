import 'dart:convert';

import 'package:labolsitadetrabajo/src/domain/models/Habilidad.dart';

RecentJobs recentJobsFromJson(String str) => RecentJobs.fromJson(json.decode(str));

String recentJobsToJson(RecentJobs data) => json.encode(data.toJson());

class RecentJobs {
  final String status;
  final List<Trabajo> data;

  RecentJobs({
    required this.status,
    required this.data,
  });

  factory RecentJobs.fromJson(Map<String, dynamic> json) => RecentJobs(
        status: json["status"],
        data: List<Trabajo>.from(json["data"].map((x) => Trabajo.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "data": List<dynamic>.from(data.map((x) => x.toJson())),
      };
}

class Trabajo {
  final int? id;
  final int? idusuario;
  final String? nombre;
  final String? celular;
  final String? imagen;
  final String encabezado;
  final String descripcion;
  final DateTime fecha_limite;
  final DateTime? createdAt;
  final double pago;
  final int contactar;
  final int experiencia;
  late int? guardado;
  final int? dias;
  final int? estado;
  final List<Datum>? listhab;

  Trabajo(
      {this.id,
      this.idusuario,
      this.nombre,
      this.celular,
      this.imagen,
      required this.encabezado,
      required this.descripcion,
      required this.fecha_limite,
      this.createdAt,
      required this.pago,
      required this.contactar,
      required this.experiencia,
      this.dias,
      this.guardado,
      this.estado,
      this.listhab});

  factory Trabajo.fromJson(Map<String, dynamic> json) => Trabajo(
        id: json["id"],
        idusuario: json["idusuario"],
        nombre: json["nombre"],
        celular: json["celular"],
        imagen: json['imagen'],
        encabezado: json["encabezado"],
        descripcion: json["descripcion"],
        fecha_limite: DateTime.parse(json["fecha_limite"]),
        createdAt: DateTime.parse(json["created_at"]),
        pago: double.parse(json["pago"]),
        contactar: json["contactar"],
        experiencia: json["experiencia"],
        dias: json["dias"],
        guardado: json['guardado'],
        estado: json['estado'],
        listhab: json["listhab"] != null
            ? List<Datum>.from(json["listhab"].map((x) => Datum.fromJson(x)))
            : [],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "idusuario": idusuario,
        "nombre": nombre,
        "celular": celular,
        "imagen": imagen,
        "encabezado": encabezado,
        "descripcion": descripcion,
        "fecha_limite":
            "${fecha_limite.year.toString().padLeft(4, '0')}-${fecha_limite.month.toString().padLeft(2, '0')}-${fecha_limite.day.toString().padLeft(2, '0')}",
        "created_at": createdAt?.toIso8601String(),
        "pago": double.parse(pago as String),
        "contactar": contactar,
        "experiencia": experiencia,
        "dias": dias,
        "guardado": guardado,
        "estado": estado,
        "listhab": listhab != null ? List<dynamic>.from(listhab!.map((x) => x.toJson())) : [],
      };
}
