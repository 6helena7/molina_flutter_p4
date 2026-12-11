import 'package:flutter/material.dart';
import 'package:molina_flutter_p4/formulari.dart';
import 'package:molina_flutter_p4/usuaris.dart';

class MenuLateralScreen extends StatefulWidget {
  const MenuLateralScreen({super.key});

  @override
  State<MenuLateralScreen> createState() => _MenuLateralScreenState();
}

class _MenuLateralScreenState extends State<MenuLateralScreen> {
  int _index = 0;

  static const _titols = ['Inici', 'Llistat', 'Perfil'];

  void _seleccionar(int index) {
    setState(() => _index = index);
    Navigator.pop(context); // tanca el drawer
  }

  Widget _pagina() {
    switch (_index) {
      case 0:
        return const Center(
          child: Text('Pantalla inici', style: TextStyle(fontSize: 24)),
        );
      case 1:
        return ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: 100,
          itemBuilder: (context, index) {
            final usuari = Usuaris(
              nom: 'Usuari ${index + 1}',
              email: 'usuari${index + 1}@gmail.com',
            );
            return Card(
              child: ListTile(
                leading: const Icon(Icons.person),
                title: Text(usuari.nom),
                subtitle: Text(usuari.email),
              ),
            );
          },
        );
      default:
        return SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 500),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    'Perfil',
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 24),
                  const Formulari(),
                ],
              ),
            ),
          ),
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Menú lateral · ${_titols[_index]}'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.primaryContainer,
              ),
              child: const Align(
                alignment: Alignment.bottomLeft,
                child: Text('Menú', style: TextStyle(fontSize: 24)),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.home),
              title: const Text('Inici'),
              selected: _index == 0,
              onTap: () => _seleccionar(0),
            ),
            ListTile(
              leading: const Icon(Icons.list),
              title: const Text('Llistat'),
              selected: _index == 1,
              onTap: () => _seleccionar(1),
            ),
            ListTile(
              leading: const Icon(Icons.person),
              title: const Text('Perfil'),
              selected: _index == 2,
              onTap: () => _seleccionar(2),
            ),
          ],
        ),
      ),
      body: _pagina(),
    );
  }
}
