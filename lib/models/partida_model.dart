import 'package:flutter/material.dart';

class PartidaModel {
  final String campeonato;
  final String time1;
  final String placar1;
  final String time2;
  final String placar2;
  final String horario;
  final String odd1;
  final String odd2;
  final IconData icone1;
  final IconData icone2;

  PartidaModel({
    required this.campeonato,
    required this.time1,
    this.placar1 = '',
    required this.time2,
    this.placar2 = '',
    this.horario = '',
    this.odd1 = '',
    this.odd2 = '',
    required this.icone1,
    required this.icone2,
  });
}
