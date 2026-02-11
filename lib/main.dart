import 'package:flutter/material.dart';

void main() => runApp(AppPapeleriaCometa());

class AppPapeleriaCometa extends StatelessWidget {
  const AppPapeleriaCometa({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: LosProductos(),

    );
  }
} // Fin clase AppPapeleriaCometa

class LosProductos extends StatelessWidget {
  const LosProductos({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        // Título de la papelería
        title: const Text(
          'Papelería Cometa Alvarado',
          style: TextStyle(color: Colors.white),
        ),
        
        // Color de fondo azul fuerte (Deep Blue)
        backgroundColor: Colors.blue[900], 
        
        // Icono principal (Leading) - Usamos una cometa (kite)
        leading: const Icon(
          Icons.kitesurfing, // El icono más cercano a una cometa en Material
          color: Colors.white,
        ),
        
        // Iconos de acción a la derecha
        actions: [
          IconButton(
            icon: const Icon(Icons.menu_book, color: Colors.white), // Libretas
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.print, color: Colors.white), // Impresora
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.account_circle, color: Colors.white), // Cuenta
            onPressed: () {},
          ),
        ],
      ),
      
      backgroundColor: Colors.purple[50],

      body: ListView(
        padding: const EdgeInsets.all(12.0),
        children: [
          // Ahora pasamos Título, Subtítulo y la URL de la imagen
          _crearTarjeta(
            'Cuadernos Profesionales', 
            'Scribe - 100 hojas', 
            'https://raw.githubusercontent.com/Alvarado-Ingrid-0456/Imagenes-para-Flutter-6to-I-Fecha-11-Feb-2026/refs/heads/main/scribe.png'
          ),
          _crearTarjeta(
            'Lápices de Colores', 
            'Prismacolor - 24 piezas', 
            'https://raw.githubusercontent.com/Alvarado-Ingrid-0456/Imagenes-para-Flutter-6to-I-Fecha-11-Feb-2026/refs/heads/main/prismacolor.png'
          ),
          _crearTarjeta(
            'Mochilas Escolares', 
            'Modelos 2026', 
            'https://raw.githubusercontent.com/Alvarado-Ingrid-0456/Imagenes-para-Flutter-6to-I-Fecha-11-Feb-2026/refs/heads/main/mochila.png'
          ),
          _crearTarjeta(
            'Calculadoras', 
            'Científicas y básicas', 
            'https://raw.githubusercontent.com/Alvarado-Ingrid-0456/Imagenes-para-Flutter-6to-I-Fecha-11-Feb-2026/refs/heads/main/calculadora.png'
          ),
        ],
      ),
    ); // Fin Scaffold
  }
} // Fin de la clase LosProductos

Widget _crearTarjeta(String titulo, String subtitulo, String urlImagen) {
  return Card(
    color: Colors.purple[400], // Morado intermedio
    elevation: 5, // Sombreado
    margin: const EdgeInsets.only(bottom: 15),
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
    child: ListTile(
      contentPadding: const EdgeInsets.all(10),
      // Avatar que recibe la URL por parámetro
      leading: CircleAvatar(
        backgroundImage: NetworkImage(urlImagen),
        radius: 30,
      ),
      title: Text(
        titulo,
        style: const TextStyle(
          color: Colors.white, 
          fontWeight: FontWeight.bold
        ),
      ),
      subtitle: Text(
        subtitulo,
        style: const TextStyle(color: Colors.white70),
      ),
      trailing: const Icon(
        Icons.favorite,
        color: Colors.pinkAccent, // Rosa mexicano
        size: 30,
      ),
    ),
  );
}