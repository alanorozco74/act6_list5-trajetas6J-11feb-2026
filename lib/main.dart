import 'package:flutter/material.dart';

void main() => runApp(const AppEstetica());

class AppEstetica extends StatelessWidget {
  const AppEstetica({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Empleados(),
    );
  }
} //fin clase AppEstetica

class Empleados extends StatelessWidget {
  const Empleados({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Estetica Charly El Alan6J',
          style: TextStyle(color: Color.fromARGB(255, 0, 0, 0)),
        ),
        centerTitle: true,
        backgroundColor: const Color.fromARGB(255, 73, 208, 82),
        leading: const Icon(
          Icons.camera_alt,
          color: Colors.black,
        ),
        actions: const [
          Icon(Icons.favorite, color: Colors.red),
          SizedBox(width: 15), // Espaciado entre iconos
          Icon(Icons.edit, color: Colors.white),
          SizedBox(width: 15), // Espaciado final
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Usamos una función para no repetir código 3 veces
            buildCard("alan orozco", "corta pelo",
                "https://raw.githubusercontent.com/alanorozco74/imagenes-para-flutter-6J-11-febrero-2026/refs/heads/main/empleados1.png"),
            buildCard("María perez", "Diseñadora de cara",
                "https://raw.githubusercontent.com/alanorozco74/imagenes-para-flutter-6J-11-febrero-2026/refs/heads/main/empleado2.png"),
            buildCard("Carlos Ruiz", "Especialista en uñas",
                "https://raw.githubusercontent.com/alanorozco74/imagenes-para-flutter-6J-11-febrero-2026/refs/heads/main/empleado3.png"),
          ],
        ),
      ),
    );
  }

  // Widget personalizado para crear las tarjetas
  Widget buildCard(String titulo, String subtitulo, String urlImagen) {
    return Card(
      color: Colors.green, // Color de fondo verde
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      elevation: 5,
      margin: const EdgeInsets.symmetric(vertical: 10),
      child: ListTile(
        contentPadding: const EdgeInsets.all(10),
        leading: CircleAvatar(
          backgroundImage: NetworkImage(urlImagen),
          radius: 30,
        ),
        title: Text(
          titulo,
          style: const TextStyle(
              color: Colors.white, fontWeight: FontWeight.bold),
        ),
        subtitle: Text(
          subtitulo,
          style: const TextStyle(color: Colors.white70),
        ),
        trailing: const Icon(
          Icons.favorite,
          color: Color.fromARGB(255, 255, 252, 92),
        ),
      ),
    );
  }
} //fin clase empleados