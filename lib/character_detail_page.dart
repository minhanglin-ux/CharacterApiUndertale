import 'package:flutter/material.dart';
import 'characters.dart';
import 'dart:async';

// =====================
//      DETALLE
// =====================
// ------------------------------
// Pantalla de detalle
// ------------------------------
// Vista principal de personaje con estilo retro y sistema de rating.
class CharacterDetailPage extends StatefulWidget {
  final Character character;
  const CharacterDetailPage( this.character, {super.key});

  @override
  // ignore: library_private_types_in_public_api
  _CharacterDetailPageState createState() => _CharacterDetailPageState();
}

class _CharacterDetailPageState extends State<CharacterDetailPage> {
  final double characterAvatarSize = 150.0;
  double _sliderValue = 10.0;

  // ------------------------------
  //    Paleta Undertale
  // ------------------------------
  // Colores centralizados para mantener consistencia visual en toda la vista.
  static const Color _bgColor = Color(0xFF000000);
  static const Color _panelColor = Color(0xFF111111);
  static const Color _borderColor = Color(0xFFFFFFFF);
  static const Color _accentColor = Color(0xFFFFD447);
  static const Color _textColor = Color(0xFFFFFFFF);

  // ------------------------------
  //      Control de rating
  // ------------------------------
  // Slider + boton para actualizar el rating del personaje.
  Widget get addYourRating {
    return Column(
      children: <Widget>[
        Container(
          padding: const EdgeInsets.symmetric(vertical: 16.0, horizontal: 16.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: <Widget>[
              Flexible(
                flex: 1,
                child: Slider(
                  activeColor: _accentColor,
                  inactiveColor: Colors.white24,
                  min: 0.0,
                  max: 10.0,
                  value: _sliderValue,
                  onChanged: (newRating) {
                    setState(() {
                      _sliderValue = newRating;
                    });
                  },
                ),
              ),
              Container(
                  width: 50.0,
                  alignment: Alignment.center,
                  child: Text(
                    '${_sliderValue.toInt()}',
                    style: const TextStyle(
                      color: _textColor,
                      fontSize: 28.0,
                      fontFamily: '8bit',
                    ),
                  )),
            ],
          ),
        ),
        submitRatingButton,
      ],
    );
  }

  void updateRating() {
    // Validacion de regla minima de calificacion.
    if (_sliderValue < 5) {
      _ratingErrorDialog();
    } else {
      setState(() {
        widget.character.rating = _sliderValue.toInt();
      });
    }
  }

  Future<void> _ratingErrorDialog() async {
    // Dialogo estilizado con marco blanco y fondo oscuro.
    return showDialog(
        context: context,
        builder: (BuildContext context) {
          return AlertDialog(
            backgroundColor: _bgColor,
            shape: RoundedRectangleBorder(
              side: const BorderSide(color: _borderColor, width: 2),
              borderRadius: BorderRadius.circular(0),
            ),
            title: const Text(
              'Error!',
              style: TextStyle(color: _textColor, fontFamily: 'Undertale'),
            ),
            content: const Text(
              "Come on! They're good!",
              style: TextStyle(color: _textColor, fontFamily: '8bit'),
            ),
            actions: <Widget>[
              TextButton(
                child: const Text(
                  'Try Again',
                  style: TextStyle(color: _accentColor, fontFamily: '8bit'),
                ),
                onPressed: () => Navigator.of(context).pop(),
              )
            ],
          );
        });
  }

  Widget get submitRatingButton {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: _bgColor,
        foregroundColor: _textColor,
        shape: RoundedRectangleBorder(
          side: const BorderSide(color: _borderColor, width: 2),
          borderRadius: BorderRadius.circular(0),
        ),
      ),
      onPressed: () => updateRating(),
      child: const Text(
        'Submit',
        style: TextStyle(fontFamily: '8bit', fontSize: 18),
      ),
    );
  }

  Widget get characterImage {
    // Hero mantiene transicion fluida desde la card del listado.
    return Hero(
      tag: widget.character,
      child: Container(
        height: characterAvatarSize, // Adjust size as needed
        width: characterAvatarSize,
        constraints: const BoxConstraints(),
        decoration: BoxDecoration(
          border: Border.all(color: _borderColor, width: 3),
          borderRadius: BorderRadius.circular(0),
          image: DecorationImage(fit: BoxFit.cover, image: NetworkImage(widget.character.gif ?? "")),
        ),
      ),
    );
  }

  Widget get rating {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: <Widget>[
        const Icon(
          Icons.star,
          size: 40.0,
          color: _accentColor,
        ),
        Text(
          '${widget.character.rating}/10',
          style: const TextStyle(
            color: _textColor,
            fontSize: 30.0,
            fontFamily: '8bit',
          ),
        )
      ],
    );
  }

  Widget get characterProfile {
    // Bloque visual principal: avatar, metadatos y rating actual.
    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.symmetric(vertical: 24.0, horizontal: 20.0),
      decoration: BoxDecoration(
        color: _panelColor,
        border: Border.all(color: _borderColor, width: 3),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: <Widget>[
          characterImage,
          const SizedBox(height: 12),
          Text(
            widget.character.name ?? 'Unknown',
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: _textColor,
              fontSize: 34.0,
              fontFamily: 'Undertale',
            ),
          ),
          Text(
            widget.character.specie ?? 'Unknown',
            style: const TextStyle(
              color: _textColor,
              fontSize: 20.0,
              fontFamily: '8bit',
            ),
          ),
          const SizedBox(height: 16),
          _buildInfoLine('Location', widget.character.location ?? 'Unknown'),
          const SizedBox(height: 8),
          _buildInfoLine('Description', widget.character.description ?? 'No description'),
          Padding(
            padding: const EdgeInsets.only(top: 20.0),
            child: rating,
          ),
        ],
      ),
    );
  }

  Widget _buildInfoLine(String label, String value) {
    // Caja de texto tipo consola retro para pares etiqueta:valor.
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: _bgColor,
        border: Border.all(color: _borderColor, width: 2),
      ),
      child: RichText(
        text: TextSpan(
          children: [
            TextSpan(
              text: '$label: ',
              style: const TextStyle(
                color: _accentColor,
                fontSize: 16,
                fontFamily: '8bit',
              ),
            ),
            TextSpan(
              text: value,
              style: const TextStyle(
                color: _textColor,
                fontSize: 16,
                fontFamily: '8bit',
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bgColor,
      appBar: AppBar(
        backgroundColor: _bgColor,
        elevation: 0,
        iconTheme: const IconThemeData(color: _textColor),
        title: Text(
          'Meet ${widget.character.name ?? ''}',
          style: const TextStyle(
            color: _textColor,
            fontFamily: 'Undertale',
            fontSize: 30,
          ),
        ),
      ),
      body: ListView(
        // Secciones separadas: perfil y panel de rating.
        children: <Widget>[
          characterProfile,
          Container(
            margin: const EdgeInsets.fromLTRB(16, 0, 16, 16),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: _panelColor,
              border: Border.all(color: _borderColor, width: 3),
            ),
            child: addYourRating,
          ),
        ],
      ),
    );
  }
}