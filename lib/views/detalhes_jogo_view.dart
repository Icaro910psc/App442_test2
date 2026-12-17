import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../models/partida_model.dart';

class DetalhesJogoView extends StatelessWidget {
  const DetalhesJogoView({super.key});

  @override
  Widget build(BuildContext context) {
    final PartidaModel jogo = Get.arguments;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.red,
        foregroundColor: Colors.white,
        title: Text(jogo.campeonato, style: const TextStyle(fontSize: 15)),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Get.back(),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Card(
              elevation: 2,
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Column(children: [Icon(jogo.icone1, size: 40, color: Colors.red), const SizedBox(height: 8), Text(jogo.time1, style: const TextStyle(fontWeight: FontWeight.bold))]),
                    Text('${jogo.placar1}  x  ${jogo.placar2}', style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
                    Column(children: [Icon(jogo.icone2, size: 40, color: Colors.blue), const SizedBox(height: 8), Text(jogo.time2, style: const TextStyle(fontWeight: FontWeight.bold))]),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            const Text('Estatísticas da Partida', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            const SizedBox(height: 12),
            const ListTile(title: Text('Posse de Bola'), trailing: Text('54%  -  46%', style: TextStyle(fontWeight: FontWeight.bold))),
            const ListTile(title: Text('Finalizações'), trailing: Text('12  -  9', style: TextStyle(fontWeight: FontWeight.bold))),
          ],
        ),
      ),
    );
  }
}
