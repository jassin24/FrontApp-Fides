import 'package:labolsitadetrabajo/src/domain/models/Propuesta.dart';

class RespPropuestas {
  final String status;
  final List<Propuesta> data;

  RespPropuestas({
    required this.status,
    required this.data,
  });

  factory RespPropuestas.fromJson(Map<String, dynamic> json) => RespPropuestas(
        status: json["status"],
        data: List<Propuesta>.from(json["data"].map((x) => Propuesta.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "data": List<dynamic>.from(data.map((x) => x.toJson())),
      };
}
