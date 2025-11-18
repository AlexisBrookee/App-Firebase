import 'package:appfirebase/services/firebase_service.dart';
import 'package:flutter/material.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Firebase CRUD"),
      ),
      body: FutureBuilder(
        future: getUsuarios(),
        builder: ((context, snapshot) {
          if (snapshot.hasData == false) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          } else {
            return ListView.builder(
              itemCount: snapshot.data?.length,
              itemBuilder: ((context, index) {
                return Dismissible(
                  // 1. BORRAR: Usamos el ID único como llave para identificar qué borrar
                  key: Key(snapshot.data?[index]['uid']),
                  background: Container(
                    color: Colors.red,
                    alignment: Alignment.centerRight,
                    padding: const EdgeInsets.only(right: 20),
                    child: const Icon(Icons.delete, color: Colors.white),
                  ),
                  direction: DismissDirection.endToStart, // Deslizar de derecha a izquierda
                  
                  // Confirmación antes de borrar
                  confirmDismiss: (direction) async {
                    bool result = false;
                    result = await showDialog(
                      context: context, 
                      builder: (context){
                        return AlertDialog(
                          title: Text("¿Eliminar a ${snapshot.data?[index]['nombre']}?"),
                          actions: [
                            TextButton(
                              onPressed: (){
                                Navigator.pop(context, false);
                              }, 
                              child: const Text("Cancelar", style: TextStyle(color: Colors.red))
                            ),
                            TextButton(
                              onPressed: (){
                                Navigator.pop(context, true);
                              }, 
                              child: const Text("Sí, borrar")
                            )
                          ],
                        );
                    });
                    return result;
                  },
                  onDismissed: (direction) async {
                    // Llamamos a la función de borrar en firebase
                    await borrarUsuario(snapshot.data?[index]['uid']);
                    // Nota: El Dismissible elimina la fila visualmente automáticamente
                  },
                  
                  // 2. EDITAR: Envuelve el contenido de la lista
                  child: ListTile(
                    title: Text(snapshot.data?[index]['nombre']),
                    subtitle: Text(snapshot.data?[index]['email'] ?? ''),
                    leading: CircleAvatar(
                      child: Text(snapshot.data?[index]['nombre'].substring(0, 1)),
                    ),
                    onTap: () async {
                      // Navegamos a la ruta '/edit' enviando los datos del usuario actual
                      await Navigator.pushNamed(context, '/edit', arguments: {
                        "nombre": snapshot.data?[index]['nombre'],
                        "email": snapshot.data?[index]['email'],
                        "nocuenta": snapshot.data?[index]['nocuenta'] ?? '',
                        "uid": snapshot.data?[index]['uid'],
                      });
                      // Actualizamos la lista al regresar de la edición
                      setState(() {}); 
                    },
                  ),
                );
              }),
            );
          }
        }),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          await Navigator.pushNamed(context, '/add');
          setState(() {});
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}