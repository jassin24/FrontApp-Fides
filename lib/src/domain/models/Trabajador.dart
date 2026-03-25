import 'package:labolsitadetrabajo/src/domain/models/Habilidad.dart';

class Trabajador {
  final String descripcion;
  final int trabajosterminados;
  final String comunicacion;
  final String puntualidad;
  final String honestidad;
  final List<Datum> habilidades;

  Trabajador({
    required this.descripcion,
    required this.trabajosterminados,
    required this.comunicacion,
    required this.puntualidad,
    required this.honestidad,
    required this.habilidades,
  });

  factory Trabajador.fromJson(Map<String, dynamic> json) => Trabajador(
        descripcion: json["descripcion"],
        trabajosterminados: json["trabajosterminados"],
        comunicacion: json["comunicacion"],
        puntualidad: json["puntualidad"],
        honestidad: json["honestidad"],
        habilidades: List<Datum>.from(json["habilidades"].map((x) => Datum.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "descripcion": descripcion,
        "trabajosterminados": trabajosterminados,
        "comunicacion": comunicacion,
        "puntualidad": puntualidad,
        "honestidad": honestidad,
        "habilidades": List<dynamic>.from(habilidades.map((x) => x.toJson())),
      };
}
