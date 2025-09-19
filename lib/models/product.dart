class Product {
  int? id;
  String nombre;
  double precio;

  Product({this.id, required this.nombre, required this.precio});

  factory Product.fromMap(Map<String, dynamic> json) => Product(
    id: json['id'],
    nombre: json['nombre'],
    precio: json['precio'],
  );

  Map<String, dynamic> toMap() => {
    'id': id,
    'nombre': nombre,
    'precio': precio,
  };
}
