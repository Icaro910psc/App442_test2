import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ExclusivosTab extends StatelessWidget {
  const ExclusivosTab({super.key});

  @override
  Widget build(BuildContext context) {
    final videos = [
      {'titulo': 'Brasileirão - Melhores Momentos', 'cor': Colors.green},
      {'titulo': 'Champions League - Resumo', 'cor': Colors.indigo},
      {'titulo': 'Entrevista Exclusiva 4-4-2', 'cor': Colors.redAccent},
    ];

    return ListView(
      padding: const EdgeInsets.all(12),
      children: [
        const Text('📺 EXCLUSIVOS 4-4-2', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
        const SizedBox(height: 10),
        ...videos.map((v) => GestureDetector(
          onTap: () => Get.snackbar('Player 4-4-2', 'A reproduzir: ${v['titulo']}', snackPosition: SnackPosition.BOTTOM),
          child: Container(
            height: 130,
            margin: const EdgeInsets.symmetric(vertical: 8),
            decoration: BoxDecoration(color: v['cor'] as Color, borderRadius: BorderRadius.circular(10)),
            child: Stack(
              alignment: Alignment.center,
              children: [
                const Icon(Icons.play_circle_fill, color: Colors.white, size: 50),
                Positioned(
                  bottom: 10,
                  left: 10,
                  child: Text(v['titulo'] as String, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14)),
                ),
              ],
            ),
          ),
        )),
      ],
    );
  }
}
