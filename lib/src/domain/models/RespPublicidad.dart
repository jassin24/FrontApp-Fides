class RespPublicidad {
  final String status;
  final List<Publicidad> data;

  RespPublicidad({
    required this.status,
    required this.data,
  });

  factory RespPublicidad.fromJson(Map<String, dynamic> json) => RespPublicidad(
        status: json["status"],
        data: List<Publicidad>.from(json["data"].map((x) => Publicidad.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "data": List<dynamic>.from(data.map((x) => x.toJson())),
      };
}

class Publicidad {
  final int id;
  final String titulo;
  final String imagen;
  final String link;

  Publicidad({
    required this.id,
    required this.titulo,
    required this.imagen,
    required this.link,
  });

  factory Publicidad.fromJson(Map<String, dynamic> json) => Publicidad(
        id: json["id"],
        titulo: json["titulo"],
        imagen: json["imagen"],
        link: json["link"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "titulo": titulo,
        "imagen": imagen,
        "link": link,
      };
}
