class SaleItem {
  int? id;
  int? ventaId;
  int productoId;
  int cantidad;
  double precio;

  SaleItem({
    this.id,
    this.ventaId,
    required this.productoId,
    required this.cantidad,
    required this.precio,
  });

  double get subtotal => cantidad * precio;

  factory SaleItem.fromMap(Map<String, dynamic> json) => SaleItem(
    id: json['id'],
    ventaId: json['ventaId'],
    productoId: json['productoId'],
    cantidad: json['cantidad'],
    precio: json['precio'],
  );

  Map<String, dynamic> toMap() => {
    'id': id,
    'ventaId': ventaId,
    'productoId': productoId,
    'cantidad': cantidad,
    'precio': precio,
  };
}
