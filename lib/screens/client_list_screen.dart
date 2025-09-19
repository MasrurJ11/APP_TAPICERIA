import 'package:flutter/material.dart';
import '../db/database_helper.dart';
import '../models/client.dart';

class ClientsListScreen extends StatefulWidget {
  @override
  _ClientsListScreenState createState() => _ClientsListScreenState();
}

class _ClientsListScreenState extends State<ClientsListScreen> {
  List<Client> clients = [];

  @override
  void initState() {
    super.initState();
    _loadClients();
  }

  Future<void> _loadClients() async {
    final data = await DatabaseHelper.instance.getClients();
    setState(() {
      clients = data;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Clientes'),
        backgroundColor: Color(0xFF344472),
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF344472), Color(0xFF1D2557)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: clients.isEmpty
            ? Center(
                child: Text(
                  'No hay clientes registrados',
                  style: TextStyle(color: Colors.white70, fontSize: 16),
                ),
              )
            : ListView.builder(
                itemCount: clients.length,
                itemBuilder: (_, i) {
                  final c = clients[i];
                  return Card(
                    color: Color(0xFF3F4E7C).withOpacity(0.9),
                    margin: EdgeInsets.symmetric(vertical: 6, horizontal: 12),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    child: ListTile(
                      title: Text(
                        c.nombre,
                        style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                      ),
                      subtitle: Text(
                        'Teléfono: ${c.telefono}\nDirección: ${c.direccion}',
                        style: TextStyle(color: Colors.white70),
                      ),
                      isThreeLine: true,
                      leading: Icon(Icons.person, color: Colors.white70),
                    ),
                  );
                },
              ),
      ),
    );
  }
}
