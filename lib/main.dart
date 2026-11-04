import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: '4-4-2 App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.red,
        scaffoldBackgroundColor: Colors.white,
      ),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;

  final List<Widget> _screens = [
    const JogosHojeTab(),
    const CalendarioTab(),
    const ExclusivosTab(),
    const PerfilTab(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(60),
        child: AppBar(
          backgroundColor: Colors.white,
          elevation: 1,
          title: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: Colors.red,
                  borderRadius: BorderRadius.circular(4),
                ),
                child: const Row(
                  children: [
                    Icon(Icons.sports_soccer, color: Colors.white, size: 16),
                    SizedBox(width: 4),
                    Text(
                      '4-4-2',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Container(
                  height: 38,
                  decoration: BoxDecoration(
                    color: Colors.grey[100],
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: Colors.grey.shade300),
                  ),
                  child: const TextField(
                    decoration: InputDecoration(
                      hintText: 'Pesquisar campeonatos, equipas...',
                      hintStyle: TextStyle(fontSize: 13, color: Colors.grey),
                      prefixIcon: Icon(Icons.search, size: 20, color: Colors.grey),
                      border: InputBorder.none,
                      contentPadding: EdgeInsets.symmetric(vertical: 8),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      body: _screens[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.red,
        unselectedItemColor: Colors.black,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: ''),
          BottomNavigationBarItem(icon: Icon(Icons.sports_soccer), label: ''),
          BottomNavigationBarItem(icon: Icon(Icons.live_tv), label: ''),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: ''),
        ],
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
      ),
    );
  }
}

// ==========================================
// TELA 1: JOGOS DE HOJE (Com rolagem e escudos)
// ==========================================
class JogosHojeTab extends StatelessWidget {
  const JogosHojeTab({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(12),
      children: [
        SizedBox(
          height: 70,
          child: ListView(
            scrollDirection: Axis.horizontal,
            children: const [
              AtalhosLogo(titulo: 'BETANO', cor: Colors.red),
              AtalhosLogo(titulo: 'CHAMPIONS', cor: Colors.red),
              AtalhosLogo(titulo: 'LIBERTADORES', cor: Colors.red),
              AtalhosLogo(titulo: 'BRASILEIRÃO', cor: Colors.red),
              AtalhosLogo(titulo: 'PREMIER LEAGUE', cor: Colors.red),
            ],
          ),
        ),
        const SizedBox(height: 10),
        const Text('⚽ JOGOS DE HOJE AO VIVO', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
        const SizedBox(height: 10),
        _buildMatchCard('UEFA CHAMPIONS LEAGUE', 'Celtic', '1', 'Lazio', '2', Icons.shield, Icons.sports_outlined),
        _buildMatchCard('CONMEBOL LIBERTADORES', 'Palmeiras', '1', 'Boca Juniors', '1', Icons.star, Icons.sports),
        _buildMatchCard('BRASILEIRÃO SÉRIE A', 'Internacional', '3', 'Grêmio', '2', Icons.flash_on, Icons.flash_off),
        _buildMatchCard('LIGUE 1', 'Stade Brestois', '1', 'Toulouse', '1', Icons.sports_soccer, Icons.sports_soccer),
        _buildMatchCard('PREMIER LEAGUE', 'Arsenal', '2', 'Chelsea', '2', Icons.sports_bar, Icons.local_activity),
        _buildMatchCard('SERIE A TIM', 'Juventus', '1', 'AC Milan', '0', Icons.shield_moon, Icons.shield),
      ],
    );
  }

  Widget _buildMatchCard(String campeonato, String time1, String placar1, String time2, String placar2, IconData icone1, IconData icone2) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 6),
      elevation: 1,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(campeonato, style: const TextStyle(fontSize: 11, color: Colors.grey, fontWeight: FontWeight.bold)),
            const Divider(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(children: [
                  Icon(icone1, size: 20, color: Colors.red),
                  const SizedBox(width: 8),
                  Text(time1, style: const TextStyle(fontWeight: FontWeight.w600)),
                ]),
                Text(placar1, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              ],
            ),
            const SizedBox(height: 6),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(children: [
                  Icon(icone2, size: 20, color: Colors.blue),
                  const SizedBox(width: 8),
                  Text(time2, style: const TextStyle(fontWeight: FontWeight.w600)),
                ]),
                Text(placar2, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class AtalhosLogo extends StatelessWidget {
  final String titulo;
  final Color cor;
  const AtalhosLogo({super.key, required this.titulo, required this.cor});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 90,
      margin: const EdgeInsets.only(right: 8),
      decoration: BoxDecoration(
        color: cor,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Center(
        child: Text(
          titulo,
          textAlign: TextAlign.center,
          style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11),
        ),
      ),
    );
  }
}

// ==========================================
// TELA 2: CALENDÁRIO / PRÓXIMOS JOGOS E ODDS
// ==========================================
class CalendarioTab extends StatelessWidget {
  const CalendarioTab({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(12),
      children: [
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: ['ONTEM', 'HOJE', 'AMANHÃ', 'SEGUNDA', 'TERÇA', 'QUARTA'].map((dia) {
              bool isHoje = dia == 'HOJE';
              return Container(
                margin: const EdgeInsets.only(right: 8),
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                decoration: BoxDecoration(
                  border: Border.all(color: isHoje ? Colors.black : Colors.grey.shade300, width: isHoje ? 2 : 1),
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Text(dia, style: TextStyle(fontWeight: isHoje ? FontWeight.bold : FontWeight.normal)),
              );
            }).toList(),
          ),
        ),
        const SizedBox(height: 16),
        const Text('🏆 QUALIFICATÓRIAS / PRÓXIMOS JOGOS', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
        const SizedBox(height: 8),
        _buildOddsItem('Venezuela', 'Chile', '18:00', '2.07', '2.15', Icons.sports, Icons.sports_soccer),
        _buildOddsItem('Paraguay', 'Bolívia', '19:30', '1.73', '2.04', Icons.shield, Icons.star),
        _buildOddsItem('Equador', 'Colômbia', '20:30', '1.94', '2.02', Icons.sports_bar, Icons.flash_on),
        _buildOddsItem('Uruguai', 'Brasil', '21:00', '2.15', '1.67', Icons.sports_esports, Icons.sports),
        _buildOddsItem('Peru', 'Argentina', '23:00', '2.86', '1.47', Icons.sports_football, Icons.shield_moon),
        _buildOddsItem('Espanha', 'França', '21:45', '1.90', '1.85', Icons.local_activity, Icons.sports_soccer),
      ],
    );
  }

  Widget _buildOddsItem(String time1, String time2, String horario, String odd1, String odd2, IconData ic1, IconData ic2) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 6),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(children: [
                  Icon(ic1, size: 16, color: Colors.red),
                  const SizedBox(width: 6),
                  Text(time1, style: const TextStyle(fontWeight: FontWeight.w500, fontSize: 13)),
                ]),
                const SizedBox(height: 6),
                Row(children: [
                  Icon(ic2, size: 16, color: Colors.blue),
                  const SizedBox(width: 6),
                  Text(time2, style: const TextStyle(fontWeight: FontWeight.w500, fontSize: 13)),
                ]),
              ],
            ),
          ),
          Text(horario, style: const TextStyle(color: Colors.grey, fontSize: 12, fontWeight: FontWeight.bold)),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(odd1, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
              const SizedBox(height: 6),
              Text(odd2, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
            ],
          ),
        ],
      ),
    );
  }
}

// ==========================================
// TELA 3: EXCLUSIVOS / VÍDEOS (Mais conteúdos)
// ==========================================
class ExclusivosTab extends StatelessWidget {
  const ExclusivosTab({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(12),
      children: [
        const Text('📺 EXCLUSIVOS 4-4-2 E DESTAQUES', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
        const SizedBox(height: 10),
        _buildVideoCard('Brasileirão - Melhores Momentos da Rodada', Colors.green),
        _buildVideoCard('MLS - Jogo Completo e Análise Tática', Colors.blue),
        _buildVideoCard('Ligue 1 - Compacto e Gols Bonitos', Colors.indigo),
        _buildVideoCard('Champions League - Resumo dos Quartos', Colors.redAccent),
        _buildVideoCard('Entrevista Exclusiva com Craques do Futebol', Colors.deepOrange),
      ],
    );
  }

  Widget _buildVideoCard(String titulo, Color corFundo) {
    return Container(
      height: 130,
      margin: const EdgeInsets.symmetric(vertical: 8),
      decoration: BoxDecoration(
        color: corFundo,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          const Icon(Icons.play_circle_fill, color: Colors.white, size: 50),
          Positioned(
            bottom: 10,
            left: 10,
            right: 10,
            child: Text(
              titulo,
              style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 13),
            ),
          ),
        ],
      ),
    );
  }
}

// ==========================================
// TELA 4: PERFIL
// ==========================================
class PerfilTab extends StatelessWidget {
  const PerfilTab({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: const [
        Center(
          child: CircleAvatar(
            radius: 40,
            backgroundColor: Colors.red,
            child: Icon(Icons.person, size: 40, color: Colors.white),
          ),
        ),
        SizedBox(height: 12),
        Center(child: Text('Utilizador 4-4-2', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold))),
        SizedBox(height: 24),
        ListTile(leading: Icon(Icons.favorite, color: Colors.red), title: Text('Clubes Favoritos')),
        ListTile(leading: Icon(Icons.notifications, color: Colors.grey), title: Text('Notificações de Jogos')),
        ListTile(leading: Icon(Icons.settings, color: Colors.grey), title: Text('Definições do Aplicativo')),
      ],
    );
  }
}
