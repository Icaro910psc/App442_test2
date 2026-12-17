import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../models/partida_model.dart';

class HomeController extends GetxController {
  var tabIndex = 0.obs;
  var diaSelecionado = 'HOJE'.obs;
  var termoPesquisa = ''.obs;

  final jogosHoje = <PartidaModel>[
    PartidaModel(campeonato: 'UEFA CHAMPIONS LEAGUE', time1: 'Celtic', placar1: '1', time2: 'Lazio', placar2: '2', icone1: Icons.shield, icone2: Icons.sports_outlined),
    PartidaModel(campeonato: 'CONMEBOL LIBERTADORES', time1: 'Palmeiras', placar1: '1', time2: 'Boca Juniors', placar2: '1', icone1: Icons.star, icone2: Icons.sports),
    PartidaModel(campeonato: 'BRASILEIRÃO SÉRIE A', time1: 'Internacional', placar1: '3', time2: 'Grêmio', placar2: '2', icone1: Icons.flash_on, icone2: Icons.flash_off),
    PartidaModel(campeonato: 'PREMIER LEAGUE', time1: 'Arsenal', placar1: '2', time2: 'Chelsea', placar2: '2', icone1: Icons.sports_bar, icone2: Icons.local_activity),
  ].obs;

  final proximosJogos = <PartidaModel>[
    PartidaModel(campeonato: 'QUALIFICATÓRIAS', time1: 'Venezuela', time2: 'Chile', horario: '18:00', odd1: '2.07', odd2: '2.15', icone1: Icons.sports, icone2: Icons.sports_soccer),
    PartidaModel(campeonato: 'QUALIFICATÓRIAS', time1: 'Paraguay', time2: 'Bolívia', horario: '19:30', odd1: '1.73', odd2: '2.04', icone1: Icons.shield, icone2: Icons.star),
    PartidaModel(campeonato: 'QUALIFICATÓRIAS', time1: 'Uruguai', time2: 'Brasil', horario: '21:00', odd1: '2.15', odd2: '1.67', icone1: Icons.sports_esports, icone2: Icons.sports),
    PartidaModel(campeonato: 'QUALIFICATÓRIAS', time1: 'Peru', time2: 'Argentina', horario: '23:00', odd1: '2.86', odd2: '1.47', icone1: Icons.sports_football, icone2: Icons.shield_moon),
  ].obs;

  List<PartidaModel> get jogosFiltrados {
    if (termoPesquisa.value.isEmpty) {
      return jogosHoje;
    }
    return jogosHoje.where((jogo) =>
      jogo.time1.toLowerCase().contains(termoPesquisa.value.toLowerCase()) ||
      jogo.time2.toLowerCase().contains(termoPesquisa.value.toLowerCase()) ||
      jogo.campeonato.toLowerCase().contains(termoPesquisa.value.toLowerCase())
    ).toList();
  }

  void mudarAba(int index) {
    tabIndex.value = index;
  }

  void selecionarDia(String dia) {
    diaSelecionado.value = dia;
  }
}
