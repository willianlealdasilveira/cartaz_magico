// lib/teste_da_varinha.dart

import 'package:flutter/material.dart';
import 'dart:math';

// ---------------- CONFIGURAÇÕES ----------------
// Cores
const Color white = Color(0xFFFFFFFF);
const Color black = Color(0xFF000000);
const Color buttonColorNormal = Color.fromRGBO(102, 51, 153, 1.0);
const Color purpleBg = Color.fromRGBO(80, 0, 150, 1.0);

// Caminho base para as imagens
const String assetBase = "assets/images/";

// Modelo de Dados para Varinha
class Varinha {
  final String personagem;
  final String madeira;
  final String nucleo;
  final String tamanho;
  final String flexibilidade;
  final String imagemVarinha;
  final String imagemFoto;

  Varinha({
    required this.personagem,
    required this.madeira,
    required this.nucleo,
    required this.tamanho,
    required this.flexibilidade,
    required this.imagemVarinha,
    required this.imagemFoto,
  });
}

// Dados Varinhas Filme
final List<Varinha> varinhasFilme = [
  Varinha(
    personagem: "Harry Potter",
    madeira: "Azevinho",
    nucleo: "Pena de Fênix",
    tamanho: "28 cm",
    flexibilidade: "Flexível",
    imagemVarinha: "harry_potter_varinha.png",
    imagemFoto: "harry_potter_foto.png",
  ),
  Varinha(
    personagem: "Hermione Granger",
    madeira: "Videira",
    nucleo: "Corda de Coração de Dragão",
    tamanho: "27.3 cm",
    flexibilidade: "Rígida",
    imagemVarinha: "hermione_granger_varinha.png",
    imagemFoto: "hermione_foto.png",
  ),
  Varinha(
    personagem: "Ron Weasley (1ª Varinha)",
    madeira: "Salgueiro",
    nucleo: "Pelo de Unicórnio",
    tamanho: "36.2 cm",
    flexibilidade: "Flexível",
    imagemVarinha: "ron_weasley_varinha1.png",
    imagemFoto: "ron_weasley_foto.png",
  ),
  Varinha(
    personagem: "Ron Weasley (2ª Varinha)",
    madeira: "Salgueiro",
    nucleo: "Pelo de Unicórnio",
    tamanho: "35.5 cm",
    flexibilidade: "Flexível",
    imagemVarinha: "ron_weasley_varinha2.png",
    imagemFoto: "ron_weasley_foto.png",
  ),
  Varinha(
    personagem: "Draco Malfoy",
    madeira: "Pilriteiro",
    nucleo: "Pelo de Unicórnio",
    tamanho: "25 cm",
    flexibilidade: "Razoavelmente flexível",
    imagemVarinha: "draco_malfoy_varinha.png",
    imagemFoto: "draco_malfoy_foto.png",
  ),
  Varinha(
    personagem: "Bellatrix Lestrange",
    madeira: "Nogueira",
    nucleo: "Corda de Coração de Dragão",
    tamanho: "32.3 cm",
    flexibilidade: "Rígida",
    imagemVarinha: "bellatrix_varinha.png",
    imagemFoto: "bellatrix_foto.png",
  ),
  Varinha(
    personagem: "Cedrico Diggory",
    madeira: "Freixo",
    nucleo: "Pelo de Unicórnio",
    tamanho: "30.5 cm",
    flexibilidade: "Flexível",
    imagemVarinha: "cedrico_varinha.png",
    imagemFoto: "cedrico_foto.png",
  ),
  Varinha(
    personagem: "Alvo Dumbledore",
    madeira: "Sabugueiro",
    nucleo: "Pelo de Cauda de Testrálio",
    tamanho: "38 cm",
    flexibilidade: "Rígida",
    imagemVarinha: "dumbledore_varinha.png",
    imagemFoto: "dumbledore_foto.png",
  ),
  Varinha(
    personagem: "Gina Weasley",
    madeira: "Teixo",
    nucleo: "Pena de Fênix",
    tamanho: "29 cm",
    flexibilidade: "Flexível",
    imagemVarinha: "gina_varinha.png",
    imagemFoto: "gina_foto.png",
  ),
  Varinha(
    personagem: "Lucius Malfoy",
    madeira: "Olmo",
    nucleo: "Corda de Coração de Dragão",
    tamanho: "45.7 cm",
    flexibilidade: "Flexível",
    imagemVarinha: "lucius_varinha.png",
    imagemFoto: "lucius_foto.png",
  ),
  Varinha(
    personagem: "Remo Lupin",
    madeira: "Cipreste",
    nucleo: "Pelo de Unicórnio",
    tamanho: "26 cm",
    flexibilidade: "Flexível",
    imagemVarinha: "lupin_varinha.png",
    imagemFoto: "lupin_foto.png",
  ),
  Varinha(
    personagem: "Neville Longbottom (1ª Varinha)",
    madeira: "Cerejeira",
    nucleo: "Corda de Coração de Dragão",
    tamanho: "33 cm",
    flexibilidade: "Flexível",
    imagemVarinha: "neville_varinha1.png",
    imagemFoto: "neville_foto.png",
  ),
  Varinha(
    personagem: "Neville Longbottom (2ª Varinha)",
    madeira: "Cerejeira",
    nucleo: "Corda de Coração de Dragão",
    tamanho: "33.5 cm",
    flexibilidade: "Flexível",
    imagemVarinha: "neville_varinha2.png",
    imagemFoto: "neville_foto.png",
  ),
  Varinha(
    personagem: "Lord Voldemort",
    madeira: "Teixo",
    nucleo: "Pena de Fênix",
    tamanho: "34.3 cm",
    flexibilidade: "Rígida",
    imagemVarinha: "voldemort_varinha.png",
    imagemFoto: "voldemort_foto.png",
  ),
  Varinha(
    personagem: "Willian Leal",
    madeira: "Pau-Brasil",
    nucleo: "Folha Tronquilho",
    tamanho: "22 cm",
    flexibilidade: "Flexível",
    imagemVarinha: "willianleal_varinha.png",
    imagemFoto: "willianleal_foto.png",
  ),
];

// ---------------- GABARITO
final Map<String, List<String>> gabaritoRespostas = {
  "Harry Potter": ["A", "A", "A", "A", "A", "A", "B"],
  "Hermione Granger": ["B", "B", "B", "B", "B", "B", "A"],
  // CORREÇÃO: Diferenciando as duas varinhas de Ron
  "Ron Weasley (1ª Varinha)": ["C", "C", "C", "C", "C", "C", "B"],
  "Ron Weasley (2ª Varinha)": [
    "C",
    "C",
    "C",
    "C",
    "C",
    "C",
    "A",
  ], // Última resposta alterada para "A"

  "Draco Malfoy": ["D", "D", "D", "D", "D", "A", "B"],
  "Bellatrix Lestrange": ["D", "A", "D", "D", "D", "A", "A"],
  "Cedrico Diggory": ["C", "C", "C", "A", "C", "C", "B"],
  "Alvo Dumbledore": ["B", "B", "B", "A", "A", "B", "A"],
  "Gina Weasley": ["A", "A", "A", "C", "B", "A", "B"],
  "Lucius Malfoy": ["D", "D", "D", "D", "B", "A", "B"],
  "Remo Lupin": ["A", "B", "B", "C", "C", "B", "B"],

  "Neville Longbottom (1ª Varinha)": ["C", "C", "B", "D", "A", "C", "B"],
  "Neville Longbottom (2ª Varinha)": ["C", "C", "B", "B", "A", "C", "B"],

  "Lord Voldemort": ["D", "A", "D", "D", "D", "B", "A"],

  "Willian Leal": ["C", "C", "B", "D", "A", "B", "B"],
};

// Modelo de Dados para Questão
class Questao {
  final String pergunta;
  final List<String> opcoes;
  final List<String> letras;

  Questao({required this.pergunta, required this.opcoes, required this.letras});
}

// QUESTÕES
final List<Questao> questoes = [
  Questao(
    pergunta: "1. Qual característica descreve você melhor?",
    opcoes: [
      "Corajoso e impulsivo",
      "Inteligente e curioso",
      "Leal e bondoso",
      "Ambicioso e estratégico",
    ],
    letras: ["A", "B", "C", "D"],
  ),
  Questao(
    pergunta: "2. Qual elemento da natureza você mais se identifica?",
    opcoes: ["Fogo", "Ar", "Terra", "Água"],
    letras: ["A", "B", "C", "D"],
  ),
  Questao(
    pergunta: "3. Se você pudesse escolher um local, qual seria?",
    opcoes: ["Floresta Proibida", "Biblioteca", "Horta do Hagrid", "Masmorras"],
    letras: ["A", "B", "C", "D"],
  ),
  Questao(
    pergunta: "4. Qual é o seu maior medo?",
    opcoes: ["Falhar", "Ignorância", "Abandono", "Irrelevância"],
    letras: ["A", "B", "C", "D"],
  ),
  Questao(
    pergunta: "5. Qual animal você gostaria de ter como mascote?",
    opcoes: ["Coruja", "Gato", "Sapo", "Cobra"],
    letras: ["A", "B", "C", "D"],
  ),
  Questao(
    pergunta: "6. Qual a sua prioridade ao fazer amigos?",
    opcoes: ["Aventura", "Conhecimento", "Fidelidade"],
    letras: ["A", "B", "C"],
  ),
  Questao(
    pergunta: "7. Qual flexibilidade você prefere?",
    opcoes: ["Rígida", "Flexível", "Muito Flexível"],
    letras: ["A", "B", "C"],
  ),
];

// ---------------- FUNÇÕES ----------------
Varinha gerarVarinhaAleatoria() {
  final random = Random();
  final madeiras = [
    "Carvalho",
    "Salgueiro",
    "Azevinho",
    "Ébano",
    "Freixo",
    "Olmo",
    "Teixo",
    "Videira",
    "Pilriteiro",
    "Pau-Brasil",
  ];
  final nucleos = [
    "Pena de Fênix",
    "Corda de Coração de Dragão",
    "Pelo de Unicórnio",
    "Escama de Basilisco",
    "Folha Tronquilho",
  ];
  final flexibilidades = [
    "Rígida",
    "Flexível",
    "Muito Flexível",
    "Razoavelmente flexível",
    "Inflexível",
  ];
  final tamanhos = ["25 cm", "30 cm", "35 cm"];

  return Varinha(
    personagem: "Um Bruxo Anônimo",
    madeira: madeiras[random.nextInt(madeiras.length)],
    nucleo: nucleos[random.nextInt(nucleos.length)],
    tamanho: tamanhos[random.nextInt(tamanhos.length)],
    flexibilidade: flexibilidades[random.nextInt(flexibilidades.length)],
    imagemVarinha: "",
    imagemFoto: "",
  );
}

// ---------------- APP E TELAS ----------------

// Esta classe substitui a antiga QuizApp e é o ponto de entrada do Quiz no seu app.
class TesteDaVarinhaScreen extends StatelessWidget {
  const TesteDaVarinhaScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Usamos um MaterialApp aninhado para que o fluxo de navegação do Quiz
    // (/, /quiz, /transicao, /resultado) funcione de forma isolada do app principal.
    return MaterialApp(
      title: 'A Varinha Escolhe o Bruxo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: purpleBg,
        // Configuração para AppBars (cores e elevação)
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.black54, // Barra semi-transparente
          foregroundColor: white, // Ícone de voltar (seta) e texto brancos
          elevation: 0,
        ),
      ),
      initialRoute: '/',
      routes: {
        // A rota inicial é a InicioScreen
        '/': (context) => const InicioScreen(),
        '/quiz': (context) => const QuizScreen(),
      },
      // Funcao para lidar com argumentos ao navegar entre telas
      onGenerateRoute: (settings) {
        if (settings.name == '/transicao') {
          final args = settings.arguments as Varinha;
          return MaterialPageRoute(
            builder: (context) => TransicaoScreen(personagemEscolhido: args),
          );
        }
        // Rota /resultado
        if (settings.name == '/resultado') {
          final args = settings.arguments as Varinha;
          return MaterialPageRoute(
            builder: (context) => ResultadoScreen(personagemEscolhido: args),
          );
        }
        return null;
      },
    );
  }
}

// ---------------- INICIO SCREEN ----------------
class InicioScreen extends StatelessWidget {
  const InicioScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // CORREÇÃO DA SETA DE VOLTAR:
      appBar: AppBar(
        title: const Text('Teste da Varinha'),
        automaticallyImplyLeading: false, // Desativa a seta automática
        leading: IconButton(
          icon: const Icon(Icons.arrow_back), // Seta de voltar
          onPressed: () {
            // FORÇA O FECHAMENTO DO QUIZ USANDO O NAVIGATOR PRINCIPAL.
            // Isso garante que ele volte para a OrderScreen (/order).
            Navigator.of(context, rootNavigator: true).pop();
          },
        ),
      ),
      // FIM DA CORREÇÃO DA SETA
      body: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('${assetBase}ollivanders.png'),
            fit: BoxFit.cover,
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(30.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.end,
            children: <Widget>[
              const Expanded(
                child: Center(
                  child: Text(
                    "A Varinha Escolhe o Bruxo\nClique abaixo para descobrir qual varinha te escolhe!",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 38,
                      fontWeight: FontWeight.bold,
                      color: Color.fromRGBO(255, 204, 102, 1.0),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              SizedBox(
                height: 60,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: buttonColorNormal,
                    foregroundColor: white,
                    textStyle: const TextStyle(fontSize: 24),
                    minimumSize: const Size.fromHeight(60),
                  ),
                  child: const Text('Começar o Quiz'),
                  onPressed: () {
                    Navigator.pushNamed(context, '/quiz');
                  },
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}

// ---------------- QUIZ SCREEN ----------------
class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  int _indexPerg = 0;
  List<String> _respostasUsuario = [];

  @override
  void initState() {
    super.initState();
    _resetQuiz();
  }

  void _resetQuiz() {
    setState(() {
      _indexPerg = 0;
      _respostasUsuario = [];
    });
  }

  void _selecionarResposta(String letra) {
    _respostasUsuario.add(letra);

    if (_indexPerg < questoes.length - 1) {
      setState(() {
        _indexPerg++;
      });
    } else {
      _navegarParaResultado();
    }
  }

  void _navegarParaResultado() {
    Varinha? personagemEscolhido;

    for (var varinha in varinhasFilme) {
      final nome = varinha.personagem;
      if (gabaritoRespostas.containsKey(nome) &&
          gabaritoRespostas[nome]!.toString() == _respostasUsuario.toString()) {
        personagemEscolhido = varinha;
        break;
      }
    }

    personagemEscolhido ??= gerarVarinhaAleatoria();

    Navigator.pushNamed(context, '/transicao', arguments: personagemEscolhido);
  }

  @override
  Widget build(BuildContext context) {
    final questaoAtual = questoes[_indexPerg];

    return Scaffold(
      // AppBar para ter o botão de voltar (seta)
      appBar: AppBar(title: const Text('Quiz')),
      body: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('${assetBase}fundo_quiz.png'),
            fit: BoxFit.cover,
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(30.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              // Pergunta Label (id: pergunta_label)
              Container(
                alignment: Alignment.center,
                height: 120,
                child: Text(
                  questaoAtual.pergunta,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 24,
                    color: white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(height: 20),
              // Opções Layout (id: opcoes_layout)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 50.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  mainAxisSize: MainAxisSize.min,
                  children: List.generate(questaoAtual.opcoes.length, (i) {
                    final letra = questaoAtual.letras[i];
                    final opcao = questaoAtual.opcoes[i];

                    return Padding(
                      padding: const EdgeInsets.only(bottom: 15.0),
                      child: SizedBox(
                        height: 60,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: buttonColorNormal,
                            foregroundColor: white,
                            textStyle: const TextStyle(fontSize: 20),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(5),
                            ),
                          ),
                          onPressed: () => _selecionarResposta(letra),
                          child: Text.rich(
                            TextSpan(
                              children: [
                                TextSpan(
                                  text: '$letra.',
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                TextSpan(text: ' $opcao'),
                              ],
                            ),
                          ),
                        ),
                      ),
                    );
                  }),
                ),
              ),
              const Spacer(),
            ],
          ),
        ),
      ),
    );
  }
}

// ---------------- TRANSICAO SCREEN ----------------
class TransicaoScreen extends StatefulWidget {
  final Varinha personagemEscolhido;

  const TransicaoScreen({super.key, required this.personagemEscolhido});

  @override
  State<TransicaoScreen> createState() => _TransicaoScreenState();
}

class _TransicaoScreenState extends State<TransicaoScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 3), () {
      if (mounted) {
        // MODIFICAÇÃO: Usar pushNamedAndRemoveUntil para limpar a pilha de quiz/transição,
        // deixando ResultadoScreen diretamente sobre a InicioScreen.
        Navigator.pushNamedAndRemoveUntil(
          context,
          '/resultado',
          ModalRoute.withName('/'), // Mantém a InicioScreen ('/') na pilha
          arguments: widget.personagemEscolhido,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('${assetBase}garrick_olivaras.png'),
            fit: BoxFit.cover,
          ),
        ),
        alignment: Alignment.center,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            const Text(
              'Sua varinha está te escolhendo...',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.bold,
                color: white,
              ),
            ),
            const SizedBox(height: 30),
            // Indicador de Carregamento
            const CircularProgressIndicator(
              valueColor: AlwaysStoppedAnimation<Color>(white),
              strokeWidth: 5.0,
            ),
          ],
        ),
      ),
    );
  }
}

// ---------------- RESULTADO SCREEN (Layout Otimizado) ----------------
class ResultadoScreen extends StatefulWidget {
  final Varinha personagemEscolhido;

  const ResultadoScreen({super.key, required this.personagemEscolhido});

  @override
  State<ResultadoScreen> createState() => _ResultadoScreenState();
}

class _ResultadoScreenState extends State<ResultadoScreen> {
  String _infosVarinha = '';

  @override
  void initState() {
    super.initState();
    _mostrarResultado();
  }

  void _mostrarResultado() {
    final personagemEscolhido = widget.personagemEscolhido;
    String tituloPersonagem;

    if (personagemEscolhido.personagem == "Um Bruxo Anônimo") {
      tituloPersonagem =
          "[b]A Varinha Te Escolheu![/b]\n(Nenhum personagem famoso possui as suas características)";
    } else {
      tituloPersonagem =
          "[b]Você é semelhante a:[/b] ${personagemEscolhido.personagem}";
    }

    setState(() {
      _infosVarinha =
          ("${tituloPersonagem}\n\n"
          "[b]Madeira:[/b] ${personagemEscolhido.madeira}\n"
          "[b]Núcleo:[/b] ${personagemEscolhido.nucleo}\n"
          "[b]Tamanho:[/b] ${personagemEscolhido.tamanho}\n"
          "[b]Flexibilidade:[/b] ${personagemEscolhido.flexibilidade}");
    });
  }

  // Função utilitária para renderizar o texto com negrito (simulando [b])
  Text _buildInfoText(String text) {
    final parts = text.split(RegExp(r'(\[b\]|\[/b\])'));
    bool isBold = false;

    return Text.rich(
      TextSpan(
        style: const TextStyle(fontSize: 18, color: white, height: 1.5),
        children: parts.map((part) {
          if (part == '[b]') {
            isBold = true;
            return const TextSpan(text: '');
          } else if (part == '[/b]') {
            isBold = false;
            return const TextSpan(text: '');
          } else {
            return TextSpan(
              text: part,
              style: TextStyle(
                fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
              ),
            );
          }
        }).toList(),
      ),
      textAlign: TextAlign.left,
    );
  }

  // FUNÇÃO CORRIGIDA: Usa o rootNavigator para voltar ao Menu Principal
  void _voltarParaMenuPrincipal() {
    // Usamos rootNavigator: true para forçar o pop a usar o Navigator do topo
    // (o do main.dart), fechando o Quiz por completo e voltando para o Menu Principal.
    Navigator.of(context, rootNavigator: true).pop();
  }

  @override
  Widget build(BuildContext context) {
    final personagemEscolhido = widget.personagemEscolhido;
    final screenSize = MediaQuery.of(context).size;

    final bool isAnon = personagemEscolhido.personagem == "Um Bruxo Anônimo";

    return Scaffold(
      // AppBar para ter o botão de voltar (seta)
      appBar: AppBar(title: const Text('Seu Resultado')),
      body: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('${assetBase}varr.png'),
            fit: BoxFit.cover,
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 30.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              // 1. TÍTULO
              Container(
                alignment: Alignment.center,
                height: screenSize.height * 0.1,
                child: const Text(
                  'Parabéns, a varinha te escolheu!',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                    color: Color.fromRGBO(255, 204, 102, 1.0),
                  ),
                ),
              ),

              const SizedBox(height: 10),

              // 2. MEIO (ROW: FOTO + INFORMAÇÕES) - Ocupa o espaço central
              Expanded(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // A. IMAGEM DO PERSONAGEM (45% da largura da tela)
                    if (!isAnon)
                      Container(
                        width: screenSize.width * 0.45,
                        alignment: Alignment.topCenter,
                        child: Image.asset(
                          '${assetBase}${personagemEscolhido.imagemFoto}',
                          fit: BoxFit.contain,
                        ),
                      ),

                    // B. CAIXA DE INFORMAÇÕES (Ocupa o resto do espaço)
                    Expanded(
                      child: Container(
                        height:
                            screenSize.height *
                            0.45, // Altura fixa para alinhamento visual
                        padding: const EdgeInsets.all(15),
                        decoration: BoxDecoration(
                          color: const Color.fromRGBO(0, 0, 0, 0.8),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: _buildInfoText(_infosVarinha),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // 3. IMAGEM DA VARINHA (Centralizada, acima do botão)
              if (!isAnon)
                Container(
                  alignment: Alignment.center,
                  height: screenSize.height * 0.1,
                  child: Image.asset(
                    '${assetBase}${personagemEscolhido.imagemVarinha}',
                    fit: BoxFit.contain,
                  ),
                ),

              const SizedBox(height: 20),

              // 4. BOTÃO VOLTAR PARA O MENU PRINCIPAL
              Center(
                child: SizedBox(
                  width: screenSize.width * 0.7,
                  height: screenSize.height * 0.08,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: buttonColorNormal,
                      foregroundColor: white,
                      textStyle: const TextStyle(fontSize: 18),
                    ),
                    onPressed: _voltarParaMenuPrincipal,
                    child: const Text('Voltar para o Menu Principal'),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
