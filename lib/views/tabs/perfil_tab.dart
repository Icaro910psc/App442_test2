import 'package:flutter/material.dart';

class PerfilTab extends StatelessWidget {
  const PerfilTab({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: const [
        Center(child: CircleAvatar(radius: 40, backgroundColor: Colors.red, child: Icon(Icons.person, size: 40, color: Colors.white))),
        SizedBox(height: 12),
        Center(child: Text('Utilizador 4-4-2', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold))),
        SizedBox(height: 24),
        ListTile(leading: Icon(Icons.favorite, color: Colors.red), title: Text('Clubes Favoritos')),
        ListTile(leading: Icon(Icons.notifications, color: Colors.grey), title: Text('Notificações de Jogos')),
        ListTile(leading: Icon(Icons.settings, color: Colors.grey), title: Text('Definições')),
      ],
    );
  }
}
