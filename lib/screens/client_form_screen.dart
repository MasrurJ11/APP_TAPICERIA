import 'package:flutter/material.dart';
import '../db/database_helper.dart';
import '../models/client.dart';

class ClientFormScreen extends StatefulWidget {
  final Client? client;
  ClientFormScreen({this.client});

  @override
  State<ClientFormScreen> createState() => _ClientFormScreenState();
}

class _ClientFormScreenState extends State<ClientFormScreen> {
  final nombreCtrl = TextEditingController();
  final telefonoCtrl = TextEditingController();
  final direccionCtrl = TextEditingController();

  @override
  void initState() {
    super.initState();
    if (widget.client != null) {
      nombreCtrl.text = widget.client!.nombre;
      telefonoCtrl.text = widget.client!.telefono ?? '';
      direccionCtrl.text = widget.client!.direccion ?? '';
    }
  }

  Future<void> _save() async {
    final nombre = nombreCtrl.text.trim();
    if (nombre.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('El nombre es obligatorio')));
      return;
    }

    final client = Client(
      id: widget.client?.id,
      nombre: nombre,
      telefono: telefonoCtrl.text.trim(),
      direccion: direccionCtrl.text.trim(),
    );

    if (widget.client == null) {
      await DatabaseHelper.instance.insertClient(client);
    } else {
      // Podrías implementar updateClient si quieres editar
    }

    Navigator.pop(context, true);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.client == null ? 'Nuevo Cliente' : 'Editar Cliente')),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(controller: nombreCtrl, decoration: InputDecoration(labelText: 'Nombre')),
            TextField(controller: telefonoCtrl, decoration: InputDecoration(labelText: 'Teléfono')),
            TextField(controller: direccionCtrl, decoration: InputDecoration(labelText: 'Dirección')),
            SizedBox(height: 20),
            ElevatedButton(onPressed: _save, child: Text('Guardar')),
          ],
        ),
      ),
    );
  }
}
