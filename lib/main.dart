import 'package:appfirebase/pages/add_usuario_page.dart';
import 'package:appfirebase/pages/edit_usuario_page.dart'; // <--- 1. NUEVO IMPORT (Paso 3)
import 'package:appfirebase/pages/home_page.dart';
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Material App',
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      routes: {
        '/': (context) => const Home(),
        '/add': (context) => const AddUsuario(),
        '/edit': (context) => const EditUsuario(), // <--- 2. NUEVA RUTA (Paso 3)
      },
    );
  }
}