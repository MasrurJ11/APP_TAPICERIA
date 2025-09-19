import 'package:flutter/material.dart';
import '../db/database_helper.dart';
import '../models/product.dart';
import '../models/client.dart';
import '../models/sale.dart';
import '../models/sale_item.dart';
import 'package:intl/intl.dart';

class SaleRegisterScreen extends StatefulWidget {
  @override
  State<SaleRegisterScreen> createState() => _SaleRegisterScreenState();
}

class _SaleRegisterScreenState extends State<SaleRegisterScreen> {
  List<Product> products = [];
  List<Client> clients = [];
  Product? selectedProduct;
  Client? selectedClient;
  final qtyCtrl = TextEditingController(text: '1');
  List<SaleItem> cart = [];

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future _load() async {
    products = await DatabaseHelper.instance.getProducts();
    clients = await DatabaseHelper.instance.getClients();
    setState(() {});
  }

  void _addToCart() {
    if (selectedProduct == null) return;
    final qty = int.tryParse(qtyCtrl.text) ?? 1;
    final item = SaleItem(
      productoId: selectedProduct!.id!,
      cantidad: qty,
      precio: selectedProduct!.precio,
    );
    setState(() => cart.add(item));
  }

  double get total => cart.fold(0, (s, it) => s + it.subtotal);

  Future _saveSale() async {
    if (selectedClient == null) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Seleccione un cliente')));
      return;
    }
    if (cart.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Agregue productos al carrito')));
      return;
    }
    final now = DateFormat('yyyy-MM-dd HH:mm:ss').format(DateTime.now());
    final sale = Sale(clienteId: selectedClient!.id, total: total, fecha: now);
    final id = await DatabaseHelper.instance.createSale(sale, cart);
    if (id > 0) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Venta registrada (ID $id)')));
      setState(() {
        cart.clear();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Registrar Venta')),
      body: Padding(
        padding: EdgeInsets.all(12),
        child: Column(
          children: [
            DropdownButton<Client>(
              isExpanded: true,
              hint: Text('Seleccione cliente'),
              value: selectedClient,
              items: clients.map((c) => DropdownMenuItem(value: c, child: Text(c.nombre))).toList(),
              onChanged: (v) => setState(() => selectedClient = v),
            ),
            Row(
              children: [
                Expanded(
                  child: DropdownButton<Product>(
                    isExpanded: true,
                    hint: Text('Seleccione producto'),
                    value: selectedProduct,
                    items: products.map((p) => DropdownMenuItem(value: p, child: Text('${p.nombre} - S/. ${p.precio}'))).toList(),
                    onChanged: (v) => setState(() => selectedProduct = v),
                  ),
                ),
                SizedBox(width: 8),
                Container(
                  width: 80,
                  child: TextField(controller: qtyCtrl, keyboardType: TextInputType.number, decoration: InputDecoration(labelText: 'Cant')),
                ),
                IconButton(icon: Icon(Icons.add_shopping_cart), onPressed: _addToCart),
              ],
            ),
            Divider(),
            Expanded(
              child: ListView.builder(
                itemCount: cart.length,
                itemBuilder: (_, i) {
                  final it = cart[i];
                  return ListTile(
                    title: Text('ID Producto: ${it.productoId} — Cant: ${it.cantidad}'),
                    subtitle: Text('S/. ${it.subtotal.toStringAsFixed(2)}'),
                    trailing: IconButton(icon: Icon(Icons.delete), onPressed: () => setState(() => cart.removeAt(i))),
                  );
                },
              ),
            ),
            Divider(),
            Text('TOTAL: S/. ${total.toStringAsFixed(2)}', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            SizedBox(height: 8),
            ElevatedButton(onPressed: _saveSale, child: Text('Guardar Venta')),
          ],
        ),
      ),
    );
  }
}
