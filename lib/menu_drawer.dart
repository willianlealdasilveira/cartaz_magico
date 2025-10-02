import 'package:flutter/material.dart';

class MenuDrawer extends StatelessWidget {
  const MenuDrawer({super.key});

  final List<Map<String, String>> menuItems = const [
    {'title': 'Teste da Varinha', 'route': '/teste_da_varinha'},
    {'title': 'Teste das Casas', 'route': '/teste_das_casas'},
    {'title': 'Teste Magizoologista', 'route': '/teste_magizoologista'},
    {'title': 'Cartaz de Procurado', 'route': '/cartaz_de_procurado'},
    {'title': 'Molduras da Casas', 'route': '/molduras_da_casas'},
    {'title': 'Profeta Diário', 'route': '/profeta_diario'},
    {'title': 'Diplomas', 'route': '/diplomas'},
    {'title': 'Sobre', 'route': '/sobre'},
  ];

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: <Widget>[
          const DrawerHeader(
            decoration: BoxDecoration(color: Colors.deepPurple),
            child: Text(
              'Menu Principal',
              style: TextStyle(color: Colors.white, fontSize: 22),
            ),
          ),
          ...menuItems.map(
            (item) => ListTile(
              title: Text(item['title']!),
              onTap: () {
                Navigator.pop(context);
                Navigator.pushNamed(context, item['route']!);
              },
            ),
          ),
        ],
      ),
    );
  }
}
