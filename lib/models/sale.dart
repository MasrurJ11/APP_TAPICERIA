class Sale {
  int? id;
  int? clienteId;
  double total;
  String fecha;

  Sale({this.id, required this.clienteId, required this.total, required this.fecha});

  factory Sale.fromMap(Map<String, dynamic> json) => Sale(
    id: json['id'],
    clienteId: json['clienteId'],
    total: json['total'],
    fecha: json['fecha'],
  );

  Map<String, dynamic> toMap() => {
    'id': id,
    'clienteId': clienteId,
    'total': total,
    'fecha': fecha,
  };
}
