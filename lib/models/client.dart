class Client {
  int? id;
  String nombre;
  String? telefono;
  String? direccion;

  Client({this.id, required this.nombre, this.telefono, this.direccion});

  factory Client.fromMap(Map<String, dynamic> json) => Client(
    id: json['id'],
    nombre: json['nombre'],
    telefono: json['telefono'],
    direccion: json['direccion'],
  );

  Map<String, dynamic> toMap() => {
    'id': id,
    'nombre': nombre,
    'telefono': telefono,
    'direccion': direccion,
  };
}
