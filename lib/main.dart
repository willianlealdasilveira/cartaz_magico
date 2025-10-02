import 'package:cartaz_magico/teste_da_varinha.dart';
import 'package:cartaz_magico/teste_das_casas.dart';
import 'package:flutter/material.dart';
import 'menu_drawer.dart';

import 'teste_magizoologista.dart';
import 'cartaz_de_procurado.dart';
import 'molduras_da_casas.dart';
import 'profeta_diario.dart';
import 'diplomas.dart';
import 'sobre.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Restaurante Temático',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.white,
          foregroundColor: Colors.black,
          elevation: 0,
        ),
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const HomeScreen(),
        '/order': (context) => const OrderScreen(),
        '/teste_da_varinha': (context) => const TesteDaVarinhaScreen(),
        '/teste_das_casas': (context) => const TesteDasCasas(),
        '/teste_magizoologista': (context) => const TesteMagizoologistaScreen(),
        '/cartaz_de_procurado': (context) => const CartazDeProcuradoScreen(),
        '/molduras_da_casas': (context) => const MoldurasDaCasasScreen(),
        '/profeta_diario': (context) => const ProfetaDiarioScreen(),
        '/diplomas': (context) => const DiplomasScreen(),
        '/sobre': (context) => const SobreScreen(),
      },
    );
  }
}

// ------------------ HOME SCREEN ------------------
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Stack(
        children: <Widget>[
          Image.asset(
            'assets/images/image_01.png',
            fit: BoxFit.cover,
            width: double.infinity,
            height: double.infinity,
          ),
          Center(
            child: Padding(
              padding: const EdgeInsets.all(40.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: <Widget>[
                  const Spacer(flex: 3),
                  Text(
                    'Entre no melhor restaurante temático do Amazonas',
                    style: TextStyle(
                      fontSize: screenWidth * 0.08,
                      fontWeight: FontWeight.w900,
                      color: Colors.white,
                      shadows: const [
                        Shadow(
                          offset: Offset(2.0, 2.0),
                          blurRadius: 5.0,
                          color: Color.fromARGB(255, 0, 0, 0),
                        ),
                      ],
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const Spacer(flex: 4),
                  SizedBox(
                    width: screenWidth * 0.20,
                    height: screenWidth * 0.20,
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.pushNamed(context, '/order');
                      },
                      style: ElevatedButton.styleFrom(
                        shape: const CircleBorder(),
                        padding: const EdgeInsets.all(15),
                        backgroundColor: Colors.black,
                      ),
                      child: Text(
                        'Entrar',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: screenWidth * 0.035,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                  const Spacer(flex: 2),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ------------------ ORDER SCREEN ------------------
class OrderScreen extends StatelessWidget {
  const OrderScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      appBar: AppBar(title: const Text("Faça seu pedido")),
      backgroundColor: Colors.transparent,
      body: Stack(
        children: <Widget>[
          Image.asset(
            'assets/images/image_02.png',
            fit: BoxFit.cover,
            width: double.infinity,
            height: double.infinity,
          ),
          Center(
            child: Text(
              'Faça seu pedido!',
              style: TextStyle(
                fontSize: screenWidth * 0.07,
                fontWeight: FontWeight.w800,
                color: Colors.white,
                shadows: const [
                  Shadow(
                    offset: Offset(2.0, 2.0),
                    blurRadius: 4.0,
                    color: Color.fromARGB(200, 0, 0, 0),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
      drawer: const MenuDrawer(),
    );
  }
}
