
import 'package:flutter/material.dart';
import 'package:molina_flutter_p4/menuLateralScreen.dart';
import 'package:molina_flutter_p4/formulari.dart';
import 'package:molina_flutter_p4/usuaris.dart';

// Per executar la app
void main() {
  runApp(const MyApp());
}

// WIDGET PRINCIPAL
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Pràctica 3',
      theme: ThemeData(
        colorScheme: .fromSeed(seedColor: Colors.tealAccent),
      ),
      home: const MenuLateralScreen(),
    );
  }
}

// PANTALLA MENU LATERAL
class MenuLateral extends StatelessWidget {
  const MenuLateral({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Menú lateral'),
      ),
      body: ListView(
        children: [
          ListTile(
            leading: const Icon(Icons.list),
            title: const Text('Pantalla inicial'),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const PantallaInicial(),
                ),
              );
            },
          ),
          ListTile(
            leading: const Icon(Icons.short_text),
            title: const Text('Llistat llarg'),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const LlistatLlargScreen(),
                ),
              );
            },
          ),
          ListTile(
            leading: const Icon(Icons.format_list_bulleted),
            title: const Text('Perfil'),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const FormulariScreen(),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
//PANTALLA FORMULARI
class FormulariScreen extends StatelessWidget {
  const FormulariScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Formulari'),
      ),
      body: const SingleChildScrollView(
        padding: EdgeInsets.all(24),
        child: Formulari(),
      ),
    );
  }
}


// PANTALLA LLISTAT CURT

class LlistatCurtScreen extends StatelessWidget {
  const LlistatCurtScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Usuaris> usuaris = [
      Usuaris(nom: 'Xavi Quesada', email: 'xavi@gmail.com'),
      Usuaris(nom: 'Josué Espinoza', email: 'josue@gmail.com'),
      Usuaris(nom: 'Andrés Buddelmann', email: 'andres@gmail.com'),
      Usuaris(nom: 'Jan Perez', email: 'jan@gmail.com'),
      Usuaris(nom: 'Paco Sanz', email: 'paco@gmail.com'),
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Llistat curt')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          for (final u in usuaris)
            Card(
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Usuari',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        const Icon(Icons.person, color: Colors.deepPurple),
                        const SizedBox(width: 8),
                        Text(
                          'Nom: ${u.nom}',
                          style: const TextStyle(fontSize: 16),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        const Icon(Icons.email, color: Colors.deepPurple),
                        const SizedBox(width: 8),
                        Text(
                          'Correu: ${u.email}',
                          style: const TextStyle(fontSize: 16),
                        ),
                      ],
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

// PANTALLA LLISTAT LLARG

class LlistatLlargScreen extends StatelessWidget {
  const LlistatLlargScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Usuaris> usuaris = List.generate(
      100,
      (i) => Usuaris(
        nom: 'Usuari ${i + 1}',
        email: 'usuari${i + 1}@gmail.com',
      ),
    );

    return Scaffold(
      appBar: AppBar(title: const Text('Llistat llarg')),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: usuaris.length,
        itemBuilder: (context, index) {
          final u = usuaris[index];

          return Card(
            elevation: 4,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Usuari',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      const Icon(Icons.person, color: Colors.deepPurple),
                      const SizedBox(width: 8),
                      Text(
                        'Nom: ${u.nom}',
                        style: const TextStyle(fontSize: 16),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      const Icon(Icons.email, color: Colors.deepPurple),
                      const SizedBox(width: 8),
                      Text(
                        'Correu: ${u.email}',
                        style: const TextStyle(fontSize: 16),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

// PANTALLA INICIAL

class PantallaInicial extends StatelessWidget {
  const PantallaInicial({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Pantalla inicial'),
      ),
      body: const Center(
        child: Text('Pàgina inicial'),
      ),
    );
  }
}
