class Propuesta {
  final int idusuario;
  final String descripcion;
  final String costo;
  final String nombre;
  final String imagen;

  Propuesta({
    required this.idusuario,
    required this.descripcion,
    required this.costo,
    required this.nombre,
    required this.imagen,
  });

  factory Propuesta.fromJson(Map<String, dynamic> json) => Propuesta(
        idusuario: json["idusuario"],
        descripcion: json["descripcion"],
        costo: json["costo"],
        nombre: json["nombre"],
        imagen: json["imagen"],
      );

  Map<String, dynamic> toJson() => {
        "idusuario": idusuario,
        "descripcion": descripcion,
        "costo": costo,
        "nombre": nombre,
        "imagen": imagen,
      };
}
