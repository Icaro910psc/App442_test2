import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/home_controller.dart';
import '../../routes/app_routes.dart';

class JogosHojeTab extends GetView<HomeController> {
  const JogosHojeTab({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(12),
      children: [
        SizedBox(
          height: 65,
          child: ListView(
            scrollDirection: Axis.horizontal,
            children: ['BETANO', 'CHAMPIONS', 'LIBERTADORES', 'BRASILEIRÃO'].map((liga) {
              return Container(
                width: 95,
                margin: const EdgeInsets.only(right: 8),
                decoration: BoxDecoration(color: Colors.red, borderRadius: BorderRadius.circular(8)),
                child: Center(
                  child: Text(liga, textAlign: TextAlign.center, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11)),
                ),
              );
            }).toList(),
          ),
        ),
        const SizedBox(height: 12),
        const Text('⚽ JOGOS DE HOJE AO VIVO', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
        const SizedBox(height: 8),
        Obx(() => Column(
          children: controller.jogosFiltrados.map((jogo) {
            return GestureDetector(
              onTap: () => Get.toNamed(Routes.DETALHES_JOGO, arguments: jogo),
              child: Card(
                margin: const EdgeInsets.symmetric(vertical: 6),
                elevation: 1,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(jogo.campeonato, style: const TextStyle(fontSize: 11, color: Colors.grey, fontWeight: FontWeight.bold)),
                      const Divider(height: 10),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(children: [Icon(jogo.icone1, size: 20, color: Colors.red), const SizedBox(width: 8), Text(jogo.time1, style: const TextStyle(fontWeight: FontWeight.w600))]),
                          Text(jogo.placar1, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(children: [Icon(jogo.icone2, size: 20, color: Colors.blue), const SizedBox(width: 8), Text(jogo.time2, style: const TextStyle(fontWeight: FontWeight.w600))]),
                          Text(jogo.placar2, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            );
          }).toList(),
        )),
      ],
    );
  }
}
