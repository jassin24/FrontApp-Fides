import 'dart:convert';

Habilidad habilidadFromJson(String str) => Habilidad.fromJson(json.decode(str));

String habilidadToJson(Habilidad dataa) => json.encode(dataa.toJson());

class Habilidad {
  final String status;
  final List<Datum> data;

  Habilidad({
    required this.status,
    required this.data,
  });

  factory Habilidad.fromJson(Map<String, dynamic> json) => Habilidad(
        status: json["status"],
        data: List<Datum>.from(json["data"].map((x) => Datum.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "data": List<dynamic>.from(data.map((x) => x.toJson())),
      };
}

class Datum {
  final int id;
  final String nombre;
  int sel;

  Datum({
    required this.id,
    required this.nombre,
    required this.sel,
  });

  factory Datum.fromJson(Map<String, dynamic> json) => Datum(
        id: json["id"],
        nombre: json["nombre"],
        sel: json["sel"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "nombre": nombre,
        "sel": sel,
      };

  void operator []=(String other, int value) {}

  void operator [](String other) {}
}
