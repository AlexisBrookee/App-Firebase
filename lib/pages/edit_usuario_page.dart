import 'package:appfirebase/services/firebase_service.dart';
import 'package:flutter/material.dart';

class EditUsuario extends StatefulWidget {
  const EditUsuario({super.key});

  @override
  State<EditUsuario> createState() => _EditUsuarioState();
}

class _EditUsuarioState extends State<EditUsuario> {
  TextEditingController nombreController = TextEditingController(text: '');
  TextEditingController emailController = TextEditingController(text: '');
  TextEditingController nocuentaController = TextEditingController(text: '');

  @override
  Widget build(BuildContext context) {
    // Recibimos los argumentos (datos del usuario) que mandamos desde el Home
    final Map arguments = ModalRoute.of(context)!.settings.arguments as Map;
    
    // Ponemos los datos existentes en los cuadros de texto
    // Usamos una pequeña validación para que no se sobrescriba si ya escribimos algo
    if(nombreController.text.isEmpty) {
        nombreController.text = arguments['nombre'];
        emailController.text = arguments['email'];
        nocuentaController.text = arguments['nocuenta'];
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Editar Usuario'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(15.0),
        child: Column(
          children: <Widget>[
            const SizedBox(height: 10),
            TextField(
              controller: nombreController,
              decoration: const InputDecoration(labelText: 'Nombre'),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: emailController,
              decoration: const InputDecoration(labelText: 'Email'),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: nocuentaController,
              decoration: const InputDecoration(labelText: 'No. cuenta'),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () async {
                // Llamamos a la función ACTUALIZAR
                await actualizarUsuario(
                    arguments['uid'], // Usamos el ID que recibimos
                    nombreController.text,
                    emailController.text,
                    nocuentaController.text
                );
                if (mounted) {
                  Navigator.pop(context);
                }
              },
              child: const Text('Actualizar'),
            ),
          ],
        ),
      ),
    );
  }
}