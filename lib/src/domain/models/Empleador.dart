class Empleador {
  final int trabajosterminados;
  final String comunicacion;
  final String puntualidad;
  final String honestidad;

  Empleador({
    required this.trabajosterminados,
    required this.comunicacion,
    required this.puntualidad,
    required this.honestidad,
  });

  factory Empleador.fromJson(Map<String, dynamic> json) => Empleador(
        trabajosterminados: json["trabajosterminados"],
        comunicacion: json["comunicacion"],
        puntualidad: json["puntualidad"],
        honestidad: json["honestidad"],
      );

  Map<String, dynamic> toJson() => {
        "trabajosterminados": trabajosterminados,
        "comunicacion": comunicacion,
        "puntualidad": puntualidad,
        "honestidad": honestidad,
      };
}
