
import 'package:flutter/material.dart';
import 'dart:async';

import 'characters.dart';
import 'new_character_form.dart';
import 'character_list.dart';

// =====================
//         APP
// =====================
// ------------------------------
//     Punto de entrada
// ------------------------------
void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // ------------------------------
      //     Configuracion global
      // ------------------------------
      // ThemeData define la base visual de toda la app.
      title: 'Character App',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const CharacterListPage(
        title: 'Character List',
      ),
    );
  }
}

class CharacterListPage extends StatefulWidget {
  final String title;
  const CharacterListPage({super.key, required this.title});

  @override
  State<CharacterListPage> createState() => _CharacterListPageState();
}

class _CharacterListPageState extends State<CharacterListPage> {
  // =====================
  //      LISTADO
  // =====================
  // ------------------------------
  //  Fuente base de personajes
  // ------------------------------
  // Esta lista es el estado central que alimenta la UI del listado.
  List<Character> characters = [
    Character('1'),
    Character('2'),
    Character('3'),
    Character('4'),
    Character('5'),
  ];

  // ------------------------------
  //   Navegacion + actualizacion
  // ------------------------------
  // Al volver del formulario, se agrega el nuevo personaje y se reconstruye
  // la pantalla para mostrarlo inmediatamente.
  Future _showCharacterForm() async {
    Character newCharacter = await Navigator.of(context).push(
      MaterialPageRoute(
        builder: (BuildContext context) => const AddCharacterFormPage(),
      ),
    );
    characters.add(newCharacter);
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    var key = GlobalKey<ScaffoldState>();
    return Scaffold(
      key: key,
      appBar: AppBar(
        // ------------------------------
        //      Identidad visual
        // ------------------------------
        // Fuente Undertale para mantener coherencia de estilo retro.
        title: Text(widget.title, style: const TextStyle(color: Colors.white, fontFamily: 'Undertale')),
        centerTitle: true,
        backgroundColor: const Color(0xFF0B479E),
        actions: <Widget>[
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () {
              _showCharacterForm();
            },
          ),
        ],
      ),
      body: Container(
        // ------------------------------
        //      Fondo principal
        // ------------------------------
        // Fondo oscuro para destacar cards y elementos pixel-art.
        color: const Color.fromARGB(255, 0, 0, 0),
        child: Center(
          child: CharacterList(characters),
        ),
      ),
    );
  }
    
}





