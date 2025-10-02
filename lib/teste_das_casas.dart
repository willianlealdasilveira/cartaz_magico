import 'dart:async';
import 'package:flutter/material.dart';

const Map<String, Color> casaColors = {
  'Grifinória': Color(0xFF7F0909),
  'Lufa-Lufa': Color(0xFFFFDB00),
  'Corvinal': Color(0xFF000A90),
  'Sonserina': Color(0xFF1A472A),
};

const Map<String, Map<String, String>> casasInfo = {
  'Grifinória': {
    'fundador': 'Godric Gryffindor',
    'animal': 'Leão',
    'fantasma': 'Fantasma da Grifinória',
    'elemento': 'Fogo',
    'lema': 'Coragem, bravura e determinação',
    'atosDiarios': 'Aventuras e desafios constantes',
    'imagem': 'assets/images/grifinoria.png',
    'chappImagem': 'assets/images/chapp_grifinoria.png',
  },
  'Lufa-Lufa': {
    'fundador': 'Helga Hufflepuff',
    'animal': 'Texugo',
    'fantasma': 'Fantasma da Lufa-Lufa',
    'elemento': 'Terra',
    'lema': 'Trabalho duro, paciência e lealdade',
    'atosDiarios': 'Ajudar e apoiar amigos',
    'imagem': 'assets/images/lufalufa.png',
    'chappImagem': 'assets/images/chapp_lufalufa.png',
  },
  'Corvinal': {
    'fundador': 'Rowena Ravenclaw',
    'animal': 'Águia',
    'fantasma': 'Fantasma da Corvinal',
    'elemento': 'Ar',
    'lema': 'Inteligência, sabedoria e criatividade',
    'atosDiarios': 'Estudar e aprender coisas novas',
    'imagem': 'assets/images/corvinal.png',
    'chappImagem': 'assets/images/chapp_corvinal.png',
  },
  'Sonserina': {
    'fundador': 'Salazar Slytherin',
    'animal': 'Serpente',
    'fantasma': 'Fantasma da Sonserina',
    'elemento': 'Água',
    'lema': 'Ambição, astúcia e liderança',
    'atosDiarios': 'Planejar e conquistar objetivos',
    'imagem': 'assets/images/sonserina.png',
    'chappImagem': 'assets/images/chapp_sonserina.png',
  },
};

class TesteDasCasas extends StatelessWidget {
  const TesteDasCasas({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      body: Stack(
        children: [
          Image.asset(
            'assets/images/escola_magia.png',
            width: double.infinity,
            height: double.infinity,
            fit: BoxFit.cover,
          ),
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Descobrir minha casa',
                  style: TextStyle(
                    fontSize: screenWidth * 0.07,
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    shadows: const [
                      Shadow(
                        offset: Offset(2, 2),
                        blurRadius: 5,
                        color: Colors.black,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 30),
                ElevatedButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.grey.shade800,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 40,
                      vertical: 15,
                    ),
                  ),
                  child: const Text(
                    'Voltar',
                    style: TextStyle(fontSize: 16, color: Colors.white),
                  ),
                ),
                const SizedBox(height: 20),
                ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const PerguntasScreen(),
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.black,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 40,
                      vertical: 20,
                    ),
                  ),
                  child: const Text(
                    'Entrar',
                    style: TextStyle(fontSize: 18, color: Colors.white),
                  ),
                ),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ----------------- Perguntas -----------------
class PerguntasScreen extends StatefulWidget {
  const PerguntasScreen({super.key});

  @override
  State<PerguntasScreen> createState() => _PerguntasScreenState();
}

class _PerguntasScreenState extends State<PerguntasScreen> {
  int perguntaIndex = 0;

  // ALTERAÇÃO: Lista para armazenar o índice da resposta (0 ou 1) de cada pergunta
  final List<int> respostasSelecionadas = [];

  final List<String> perguntas = [
    'Você prefere enfrentar desafios ou ajudar os outros?',
    'Você valoriza inteligência ou ambição?',
    'Você age com coragem ou astúcia?',
  ];

  final List<List<String>> respostas = [
    ['Desafios', 'Ajudar'],
    ['Inteligência', 'Ambição'],
    ['Coragem', 'Astúcia'],
  ];

  // REMOVIDO: A lista de pontuações não é mais necessária

  void escolherResposta(int index) {
    setState(() {
      // 1. Armazena o índice da resposta (0 ou 1)
      respostasSelecionadas.add(index);

      // 2. REMOVIDA A LÓGICA DE PONTUAÇÃO, POIS AGORA USAMOS A COMBINAÇÃO

      if (perguntaIndex < perguntas.length - 1) {
        perguntaIndex++;
      } else {
        // 3. Passa a lista de respostas para a tela de decisão
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) =>
                DecisaoScreen(respostas: respostasSelecionadas),
          ),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    return Scaffold(
      body: Stack(
        children: [
          Image.asset(
            'assets/images/chapeu_seletor.png',
            width: double.infinity,
            height: double.infinity,
            fit: BoxFit.cover,
          ),
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  perguntas[perguntaIndex],
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: screenWidth * 0.05,
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    shadows: const [
                      Shadow(
                        offset: Offset(2, 2),
                        blurRadius: 4,
                        color: Colors.black,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                ...List.generate(
                  respostas[perguntaIndex].length,
                  (i) => Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    child: ElevatedButton(
                      onPressed: () => escolherResposta(i),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.black87,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 30,
                          vertical: 15,
                        ),
                      ),
                      child: Text(
                        respostas[perguntaIndex][i],
                        style: const TextStyle(color: Colors.white),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ----------------- Tela de Decisão -----------------
class DecisaoScreen extends StatefulWidget {
  // ALTERAÇÃO: Recebe as 3 respostas (índices 0 ou 1)
  final List<int> respostas;
  const DecisaoScreen({super.key, required this.respostas});

  @override
  State<DecisaoScreen> createState() => _DecisaoScreenState();
}

class _DecisaoScreenState extends State<DecisaoScreen> {
  String casaEscolhida = 'Grifinória';

  // NOVO: Mapeamento de combinações de respostas para Casas, baseado na sua tabela
  // Chave no formato "P1-P2-P3", onde Px é o índice da resposta (0 ou 1)
  static const Map<String, String> combinacoesCasas = {
    // P1: Desafios(0) | P2: Inteligência(0) | P3: Coragem(0) -> Grifinória
    '0-0-0': 'Grifinória',
    // P1: Desafios(0) | P2: Inteligência(0) | P3: Astúcia(1) -> Corvinal
    '0-0-1': 'Corvinal',
    // P1: Desafios(0) | P2: Ambição(1) | P3: Coragem(0) -> Grifinória
    '0-1-0': 'Grifinória',
    // P1: Desafios(0) | P2: Ambição(1) | P3: Astúcia(1) -> Sonserina
    '0-1-1': 'Sonserina',

    // P1: Ajudar(1) | P2: Inteligência(0) | P3: Coragem(0) -> Lufa-Lufa
    '1-0-0': 'Lufa-Lufa',
    // P1: Ajudar(1) | P2: Inteligência(0) | P3: Astúcia(1) -> Corvinal
    '1-0-1': 'Corvinal',
    // P1: Ajudar(1) | P2: Ambição(1) | P3: Coragem(0) -> Lufa-Lufa
    '1-1-0': 'Lufa-Lufa',
    // P1: Ajudar(1) | P2: Ambição(1) | P3: Astúcia(1) -> Sonserina
    '1-1-1': 'Sonserina',
  };

  @override
  void initState() {
    super.initState();

    // 1. Converte a lista de respostas em uma chave de combinação (ex: '0-1-0')
    final String chaveRespostas = widget.respostas.join('-');

    // 2. Busca a casa correspondente na tabela de combinações
    // Se a chave não for encontrada (impossível no teste de 3 perguntas), assume Grifinória
    casaEscolhida = combinacoesCasas[chaveRespostas] ?? 'Grifinória';

    // O restante da lógica de timer e navegação permanece igual
    Timer(const Duration(seconds: 3), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => ResultadoScreen(casa: casaEscolhida),
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    return Scaffold(
      body: Stack(
        children: [
          Image.asset(
            'assets/images/chapeu_seletor.png',
            width: double.infinity,
            height: double.infinity,
            fit: BoxFit.cover,
          ),
          Center(
            child: Text(
              'O Chapéu Seletor está decidindo sua casa...',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: screenWidth * 0.06,
                fontWeight: FontWeight.bold,
                color: Colors.white,
                shadows: const [
                  Shadow(
                    offset: Offset(2, 2),
                    blurRadius: 4,
                    color: Colors.black,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ----------------- Tela de Resultado -----------------
class ResultadoScreen extends StatelessWidget {
  final String casa;
  const ResultadoScreen({super.key, required this.casa});

  @override
  Widget build(BuildContext context) {
    final info = casasInfo[casa]!;
    final screenWidth = MediaQuery.of(context).size.width;
    final isSmallScreen = screenWidth < 600;

    return Scaffold(
      appBar: AppBar(title: Text(casa), backgroundColor: casaColors[casa]),
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/escola_magia.png'),
            fit: BoxFit.cover,
          ),
        ),
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Container(
              decoration: BoxDecoration(
                border: Border.all(color: casaColors[casa]!, width: 4),
                borderRadius: BorderRadius.circular(12),
                color: Colors.black.withOpacity(0.6),
              ),
              padding: const EdgeInsets.all(16),
              child: isSmallScreen
                  ? Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Image.asset(info['imagem']!),
                        const SizedBox(height: 20),
                        _buildInfoColumn(info),
                        const SizedBox(height: 20),
                        _buildVoltarButton(context),
                      ],
                    )
                  : Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          flex: 1,
                          child: Image.asset(
                            info['imagem']!,
                            fit: BoxFit.contain,
                          ),
                        ),
                        const SizedBox(width: 20),
                        Expanded(
                          flex: 2,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              _buildInfoColumn(info),
                              const SizedBox(height: 20),
                              _buildVoltarButton(context),
                            ],
                          ),
                        ),
                      ],
                    ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildInfoColumn(Map<String, String> info) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Fundador: ${info['fundador']}',
          style: const TextStyle(color: Colors.white, fontSize: 18),
        ),
        Text(
          'Animal: ${info['animal']}',
          style: const TextStyle(color: Colors.white, fontSize: 18),
        ),
        Text(
          'Fantasma: ${info['fantasma']}',
          style: const TextStyle(color: Colors.white, fontSize: 18),
        ),
        Text(
          'Elemento: ${info['elemento']}',
          style: const TextStyle(color: Colors.white, fontSize: 18),
        ),
        Text(
          'Lema: ${info['lema']}',
          style: const TextStyle(color: Colors.white, fontSize: 18),
        ),
        Text(
          'Atos Diários: ${info['atosDiarios']}',
          style: const TextStyle(color: Colors.white, fontSize: 18),
        ),
      ],
    );
  }

  Widget _buildVoltarButton(BuildContext context) {
    return ElevatedButton(
      onPressed: () {
        Navigator.popUntil(context, (route) => route.isFirst);
      },
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.black,
        padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
      ),
      child: const Text(
        'Voltar',
        style: TextStyle(color: Colors.white, fontSize: 18),
      ),
    );
  }
}
