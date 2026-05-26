import 'package:flutter/material.dart';
import 'character_card.dart';
import 'characters.dart';

// =====================
//      LISTA UI
// =====================
// ------------------------------
// Contenedor del listado
// ------------------------------
// Renderiza una lista perezosa de cards de personajes.
class CharacterList extends StatelessWidget {
  final List<Character> characters;
  const CharacterList(this.characters, {super.key});

  @override
  Widget build(BuildContext context) {
    return _buildList(context);
  }

  ListView _buildList(context) {
    // ------------------------------
    //   ListView.builder
    // ------------------------------
    // Builder para escalar mejor que construir todos los elementos a la vez.
    return ListView.builder(
      itemCount: characters.length,
      // ignore: avoid_types_as_parameter_names
      itemBuilder: (context, int) {
        return CharacterCard(characters[int]);
      },
    );
  }
}