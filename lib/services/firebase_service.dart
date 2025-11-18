import 'package:cloud_firestore/cloud_firestore.dart';

FirebaseFirestore db = FirebaseFirestore.instance;

// 1. LEER (Con ID)
Future<List> getUsuarios() async {
  List usuarios = [];
  CollectionReference collectionReferenceUsuarios = db.collection('usuarios');
  
  QuerySnapshot queryUsuarios = await collectionReferenceUsuarios.get();

  for (var documento in queryUsuarios.docs) {
    final Map<String, dynamic> data = documento.data() as Map<String, dynamic>;
    
    // Creamos un mapa que incluye el ID del documento ('uid')
    // y el resto de los datos.
    final person = {
      "uid": documento.id, // <--- ESTO ES LO IMPORTANTE
      "nombre": data['nombre'],
      "email": data['email'],
      "nocuenta": data['nocuenta'],
    };
    
    usuarios.add(person);
  }
  
  return usuarios;
}

// 2. GUARDAR
Future<void> agregarUsuario(String nNombre, String nEmail, String nCuenta) async {
  await db.collection('usuarios').add({
    'nombre': nNombre,
    'email': nEmail,
    'nocuenta': nCuenta,
  });
}

// 3. ACTUALIZAR (Nueva función)
Future<void> actualizarUsuario(String uid, String nNombre, String nEmail, String nCuenta) async {
  await db.collection('usuarios').doc(uid).set({
    'nombre': nNombre,
    'email': nEmail,
    'nocuenta': nCuenta,
  });
}

// 4. BORRAR (Nueva función)
Future<void> borrarUsuario(String uid) async {
  await db.collection('usuarios').doc(uid).delete();
}