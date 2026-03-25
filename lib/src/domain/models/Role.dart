class Role {
  int id;
  String nombre;
  String route;
  String imagen;

  Role({
    required this.id,
    required this.nombre,
    required this.route,
    required this.imagen,
  });

  factory Role.fromJson(Map<String, dynamic> json) => Role(
        id: json["id"],
        nombre: json["nombre"],
        route: json["route"],
        imagen: json["imagen"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "nombre": nombre,
        "route": route,
        "imagen": imagen,
      };
}
