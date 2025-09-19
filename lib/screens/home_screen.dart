import 'package:flutter/material.dart';
import 'login_screen.dart';

class HomeScreen extends StatelessWidget {
  final List<Map<String, dynamic>> menuOptions = [
    {'icon': Icons.shopping_bag, 'label': 'Catálogo', 'route': '/products'},
    {'icon': Icons.design_services, 'label': 'Mi Trabajo', 'route': '/mywork'},
    {'icon': Icons.info, 'label': 'Nosotros', 'route': '/about'},
    {'icon': Icons.share, 'label': 'Redes Sociales', 'route': '/social'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: Text('Tapicería Alberto - Tienda'),
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          Stack(
            children: [
              IconButton(
                icon: Icon(Icons.shopping_cart),
                onPressed: () {
                  Navigator.pushNamed(context, '/cart');
                },
              ),
              Positioned(
                right: 6,
                top: 6,
                child: CircleAvatar(
                  radius: 8,
                  backgroundColor: Colors.red,
                  child: Text('3', style: TextStyle(fontSize: 10, color: Colors.white)),
                ),
              )
            ],
          )
        ],
      ),
      drawer: Drawer(
        child: ListView(
          children: [
            DrawerHeader(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFF344472), Color(0xFF1D2557)],
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(Icons.chair, color: Colors.white, size: 48),
                  SizedBox(height: 8),
                  Text('Tapicería Alberto', style: TextStyle(color: Colors.white, fontSize: 20)),
                  Text('Calidad en tapicería automotriz', style: TextStyle(color: Colors.white70)),
                ],
              ),
            ),
            ListTile(
              leading: Icon(Icons.list_alt),
              title: Text('Mis Pedidos'),
              onTap: () {
                Navigator.pushNamed(context, '/orders');
              },
            ),
            ListTile(
              leading: Icon(Icons.history),
              title: Text('Historial'),
              onTap: () {
                Navigator.pushNamed(context, '/history');
              },
            ),
            ListTile(
              leading: Icon(Icons.build),
              title: Text('Servicios'),
              onTap: () {
                Navigator.pushNamed(context, '/services');
              },
            ),
            ListTile(
              leading: Icon(Icons.phone),
              title: Text('Contacto'),
              onTap: () {
                Navigator.pushNamed(context, '/contact');
              },
            ),
            ListTile(
              leading: Icon(Icons.store),
              title: Text('Visítanos'),
              onTap: () {
                // Aquí puedes abrir Google Maps o pantalla con mapa
              },
            ),
            ListTile(
              leading: Icon(Icons.public),
              title: Text('Redes Sociales'),
              onTap: () {
                Navigator.pushNamed(context, '/social');
              },
            ),
            Divider(),
            ListTile(
              leading: Icon(Icons.logout),
              title: Text('Cerrar sesión'),
              onTap: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (_) => LoginScreen()),
                );
              },
            ),
          ],
        ),
      ),
      body: Stack(
        children: [
          // Fondo
          Positioned.fill(
            child: Image.network(
              'https://images.pexels.com/photos/163077/leather-leather-seats-seat-car-163077.jpeg',
              fit: BoxFit.cover,
              color: Colors.black.withOpacity(0.3),
              colorBlendMode: BlendMode.darken,
            ),
          ),

          // Contenido central
          Center(
            child: SingleChildScrollView(
              padding: EdgeInsets.all(24),
              child: Column(
                children: [
                  Icon(Icons.chair_rounded, size: 64, color: Colors.white70),
                  SizedBox(height: 12),
                  Text(
                    'Bienvenido a Tapicería Alberto',
                    style: TextStyle(fontSize: 22, color: Colors.white, fontWeight: FontWeight.bold),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 32),

                  // Menú Grid con GridView
                  GridView.count(
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    crossAxisCount: 2,
                    mainAxisSpacing: 12,
                    crossAxisSpacing: 24,
                    childAspectRatio: 1,
                    children: menuOptions.map((option) {
                      return _buildMenuCard(context, option['icon'], option['label'], option['route']);
                    }).toList(),
                  ),

                  SizedBox(height: 32),

                  // Carrusel de productos destacados (scroll horizontal)
                  SizedBox(
                    height: 180,
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      children: [
                        _buildProductCard('Asiento de Cuero Negro', 'https://images.pexels.com/photos/1078958/pexels-photo-1078958.jpeg'),
                        _buildProductCard('Cuero Rojo Premium', 'https://images.pexels.com/photos/1082656/pexels-photo-1082656.jpeg'),
                      ],
                    ),
                  ),

                  SizedBox(height: 32),

                  // Footer simple
                  Text(
                    '© 2025 Tapicería Alberto',
                    style: TextStyle(color: Colors.white54, fontSize: 12),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMenuCard(BuildContext context, IconData icon, String label, String route) {
    return InkWell(
      borderRadius: BorderRadius.circular(16),
      onTap: () => Navigator.pushNamed(context, route),
      child: Container(
        width: 140,
        height: 140,
        decoration: BoxDecoration(
          color: Colors.indigo.shade700.withOpacity(0.8),
          borderRadius: BorderRadius.circular(16),
          boxShadow: [BoxShadow(color: Colors.black45, blurRadius: 8, offset: Offset(0, 4))],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 48, color: Colors.white),
            SizedBox(height: 12),
            Text(label, style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
          ],
        ),
      ),
    );
  }

  Widget _buildProductCard(String title, String imageUrl) {
    return Container(
      width: 160,
      margin: EdgeInsets.symmetric(horizontal: 8),
      decoration: BoxDecoration(
        color: Colors.white10,
        borderRadius: BorderRadius.circular(12),
        image: DecorationImage(
          image: NetworkImage(imageUrl),
          fit: BoxFit.cover,
          colorFilter: ColorFilter.mode(Colors.black26, BlendMode.darken),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black54,
            blurRadius: 6,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: Align(
        alignment: Alignment.bottomLeft,
        child: Container(
          padding: EdgeInsets.all(8),
          color: Colors.black54,
          child: Text(
            title,
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, shadows: [
              Shadow(
                blurRadius: 4,
                color: Colors.black87,
                offset: Offset(1, 1),
              ),
            ]),
          ),
        ),
      ),
    );
  }
}
