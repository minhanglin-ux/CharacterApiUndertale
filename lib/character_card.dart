import 'package:flutter_load_json/characters.dart';
import 'character_detail_page.dart';
import 'package:flutter/material.dart';

// =====================
//      CARD UI
// =====================
// ------------------------------
// Tarjeta individual
// ------------------------------
// Muestra preview del personaje y abre el detalle al tocar.
class CharacterCard extends StatefulWidget{
  final Character character;
  const CharacterCard(this.character, {super.key});

  @override
  // ignore: library_private_types_in_public_api, no_logic_in_create_state
  _CharacterCardState createState() => _CharacterCardState(character);
}

class _CharacterCardState extends State<CharacterCard> {
  Character character;
  String? renderURL;

  _CharacterCardState(this.character);

  @override
  void initState() {
    super.initState();
    // ------------------------------
    // Carga inicial del preview
    // ------------------------------
    // Se recupera el GIF una vez al montar la card.
    fetchGif();
  }
  
  Widget get characterGif {
    // ------------------------------
    //  Animacion de carga visual
    // ------------------------------
    // CrossFade entre placeholder y GIF cuando llega la URL.
    var digimonGif = Hero(
      tag: character,
      child: Container(
        height: 100,
        width: 100,
        decoration: BoxDecoration(
          shape: BoxShape.rectangle,
          image: DecorationImage(
            fit: BoxFit.cover,
            image: NetworkImage(renderURL ?? ""),
          ),
        ),
      ),
    );

    var placeholder = Container(
      height: 100,
      width: 100,
      decoration: BoxDecoration(
        shape: BoxShape.rectangle,
        color: Colors.grey),
      alignment: Alignment.center,
      child: const Text(
        'No GIF',
        style: TextStyle(color: Colors.white),
        textAlign: TextAlign.center,
      ),
    );

    var crossFade = AnimatedCrossFade(
      firstChild: placeholder,
      secondChild: digimonGif,
      crossFadeState: renderURL == null
          ? CrossFadeState.showFirst
          : CrossFadeState.showSecond,
      duration: const Duration(milliseconds: 1000),
    );

    return crossFade;
  }

  void fetchGif() async {
    await character.getGifUrl();
    setState(() {
      renderURL = character.gif;
    });
  }

  // ------------------------------
  //      Estilo de card
  // ------------------------------
  // Borde blanco y fondo negro para mantener look retro/pixel.
  Widget get characterCard {
    return Positioned(
      right: 0.0,
      left: 0.0,
      child: SizedBox(
        width: MediaQuery.of(context).size.width * 100/ 100,
        height: 0115,
        child: Card(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(0),
            side: BorderSide(
              color: const Color.fromARGB(255, 255, 255, 255),
              width: 2.0,
            ),
          ),
          color: const Color.fromARGB(255, 0, 0, 0),
          child: Row(
            children: [
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: characterGif,
              ),
              Padding(
                padding: const EdgeInsets.only(top: 8, bottom: 8, left: 64),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: <Widget>[
                    Text(
                      character.name ?? 'Unknown Name',
                      style: const TextStyle(
                        color: Color.fromARGB(255, 255, 255, 255), 
                        fontSize: 27.0,
                        fontFamily: '8bit'
                        ),
                    ),
                    Row(
                      children: <Widget>[
                        const Icon(Icons.star, color: Color.fromARGB(255, 255, 255, 255)),
                        Text(': ${widget.character.rating}/10', 
                        style: const TextStyle(
                          color: Color.fromARGB(255, 255, 255, 255), 
                          fontSize: 14.0,
                          fontFamily: '8bit'
                          )
                        )
                      ],
                    )
                  ],
                ),
              ),
            ],
          )
        ),
      ),
    );
  }
  
  Future<void> showCharacterDetailPage() async {
    // ------------------------------
    // Navegacion + refresco local
    // ------------------------------
    // Al regresar del detalle, se fuerza rebuild para reflejar cambios
    // como rating actualizado.
    await Navigator.of(context).push(
      MaterialPageRoute(builder: (context)  {
        return CharacterDetailPage(character);
      }),
    );

    if (!mounted) {
      return;
    }

    // Rebuild card to reflect any data changes made in the detail screen.
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => showCharacterDetailPage(),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 16.0),
        child: SizedBox(
          height: 115,
          child: Stack(
            children: <Widget>[
              characterCard,
            ],
          ),
        )
    ));
  }
}