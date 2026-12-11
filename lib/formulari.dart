import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class Formulari extends StatefulWidget {
  const Formulari({super.key});

  @override
  State<Formulari> createState() => _FormulariState();
}

class _FormulariState extends State<Formulari> {
  bool _passwordVisible = false;
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const SizedBox(height: 16),
          TextFormField(
            autovalidateMode: AutovalidateMode.onUserInteraction,
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'Si us plau, introdueix el teu nom i cognoms';
              }
              else if (value.length < 5) {
                return 'El nom i cognoms ha de tenir almenys 5 caràcters';
              }
              return null;
            },
            initialValue: 'Nom i cognoms',
            decoration: const InputDecoration(
              labelText: 'Nom i cognoms',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 20),
          TextFormField(
            autovalidateMode: AutovalidateMode.onUserInteraction,
            validator: (value) {
              if (value == null || value.isEmpty || !RegExp(r'^(?!\.)(?!.*\.\.)[a-zA-Z0-9._%+-]{1,64}(?<!\.)@[a-zA-Z0-9-]+(\.[a-zA-Z0-9-]+)*\.[a-zA-Z]{2,}$').hasMatch(value)) {
                    return 'Si us plau, introdueix un correu electrònic vàlid';
              }
              return null;
            },
            initialValue: 'Correu',
            keyboardType: TextInputType.emailAddress,
            decoration: const InputDecoration(
              labelText: 'Correu',
              border: OutlineInputBorder(),
              errorStyle: TextStyle(color: Colors.red),
            ),
          ),
          const SizedBox(height: 20),
          TextFormField(
            autovalidateMode: AutovalidateMode.onUserInteraction,
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'Si us plau, introdueix una contrassenya';
              }
              else if (value.length <7 || value.length > 25) {
                return 'La contrassenya ha de tenir entre 7 i 25 caràcters';
              }
              return null;
            },
            initialValue: 'Contrassenya',
            obscureText: !_passwordVisible,
            decoration: InputDecoration(
              labelText: 'Contrassenya',
              border: const OutlineInputBorder(),
              suffixIcon: IconButton(
                tooltip: _passwordVisible
                    ? 'Ocultar contraseña'
                    : 'Mostrar contraseña',
                icon: Icon(
                  _passwordVisible ? Icons.visibility_off : Icons.visibility,
                ),
                onPressed: () {
                  setState(() {
                    _passwordVisible = !_passwordVisible;
                  });
                },
              ),
            ),
          ),
          const SizedBox(height: 20),
          TextFormField(
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'Si us plau, introdueix un número de telèfon';
              }
              return null;
            },
            keyboardType: TextInputType.number,
            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
            decoration: const InputDecoration(
              labelText: 'Telefon',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 24),
          ElevatedButton(
            onPressed: () {
              _formKey.currentState?.validate();
            },
            child: const Text('Enviar'),
          ),
        ],
      ),
    );
  }
}
