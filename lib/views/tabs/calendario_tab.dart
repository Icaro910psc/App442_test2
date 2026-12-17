import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/home_controller.dart';

class CalendarioTab extends GetView<HomeController> {
  const CalendarioTab({super.key});

  @override
  Widget build(BuildContext context) {
    final dias = ['ONTEM', 'HOJE', 'AMANHÃ', 'SEGUNDA', 'TERÇA'];

    return ListView(
      padding: const EdgeInsets.all(12),
      children: [
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Obx(() => Row(
            children: dias.map((dia) {
              bool isSelected = controller.diaSelecionado.value == dia;
              return GestureDetector(
                onTap: () => controller.selecionarDia(dia),
                child: Container(
                  margin: const EdgeInsets.only(right: 8),
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  decoration: BoxDecoration(
                    color: isSelected ? Colors.red.withOpacity(0.1) : Colors.transparent,
                    border: Border.all(color: isSelected ? Colors.red : Colors.grey.shade300, width: isSelected ? 2 : 1),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text(dia, style: TextStyle(fontWeight: isSelected ? FontWeight.bold : FontWeight.normal, color: isSelected ? Colors.red : Colors.black)),
                ),
              );
            }).toList(),
          )),
        ),
        const SizedBox(height: 16),
        const Text('🏆 PRÓXIMOS JOGOS E ODDS', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
        const SizedBox(height: 8),
        ...controller.proximosJogos.map((jogo) => Container(
          margin: const EdgeInsets.symmetric(vertical: 6),
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(color: Colors.grey[50], borderRadius: BorderRadius.circular(8), border: Border.all(color: Colors.grey.shade200)),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(children: [Icon(jogo.icone1, size: 16, color: Colors.red), const SizedBox(width: 6), Text(jogo.time1, style: const TextStyle(fontWeight: FontWeight.w500))]),
                    const SizedBox(height: 6),
                    Row(children: [Icon(jogo.icone2, size: 16, color: Colors.blue), const SizedBox(width: 6), Text(jogo.time2, style: const TextStyle(fontWeight: FontWeight.w500))]),
                  ],
                ),
              ),
              Text(jogo.horario, style: const TextStyle(color: Colors.grey, fontWeight: FontWeight.bold)),
              const SizedBox(width: 14),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(jogo.odd1, style: const TextStyle(fontWeight: FontWeight.bold)),
                  const SizedBox(height: 6),
                  Text(jogo.odd2, style: const TextStyle(fontWeight: FontWeight.bold)),
                ],
              ),
            ],
          ),
        )),
      ],
    );
  }
}
