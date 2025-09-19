import 'package:flutter/material.dart';
import '../db/database_helper.dart';
import '../models/product.dart';

class ProductFormScreen extends StatefulWidget {
  final Product? product;
  ProductFormScreen({this.product});

  @override
  State<ProductFormScreen> createState() => _ProductFormScreenState();
}

class _ProductFormScreenState extends State<ProductFormScreen> {
  final nombreCtrl = TextEditingController();
  final precioCtrl = TextEditingController();

  @override
  void initState() {
    super.initState();
    if (widget.product != null) {
      nombreCtrl.text = widget.product!.nombre;
      precioCtrl.text = widget.product!.precio.toString();
    }
  }

  Future<void> _save() async {
    final nombre = nombreCtrl.text.trim();
    final precio = double.tryParse(precioCtrl.text.trim()) ?? 0;

    if (nombre.isEmpty || precio <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Ingrese datos válidos')));
      return;
    }

    final product = Product(
      id: widget.product?.id,
      nombre: nombre,
      precio: precio,
    );

    if (widget.product == null) {
      await DatabaseHelper.instance.insertProduct(product);
    } else {
      // Implementar updateProduct si quieres editar
    }

    Navigator.pop(context, true);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.product == null ? 'Nuevo Producto' : 'Editar Producto')),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(controller: nombreCtrl, decoration: InputDecoration(labelText: 'Nombre')),
            TextField(controller: precioCtrl, decoration: InputDecoration(labelText: 'Precio'), keyboardType: TextInputType.number),
            SizedBox(height: 20),
            ElevatedButton(onPressed: _save, child: Text('Guardar')),
          ],
        ),
      ),
    );
  }
}
