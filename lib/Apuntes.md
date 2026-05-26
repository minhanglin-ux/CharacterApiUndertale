## Context i objectiu de la pràctica

Partint de l’exemple Basic Dogs App Setup, s’ha transformat el projecte en una app de llista de personatges. En aquest cas, el tema triat ha estat Undertale. L’objectiu ha estat entendre primer com es carreguen les dades en Dart i, després, modificar el codi base per millorar el resultat visual i funcional.

## Font de dades utilitzada

La informació s’ha obtingut des d’una API de proves creada amb mockAPI. En el codi, la crida es veu a la classe Character:

```dart
var uri = Uri.https(
  '69374445f8dc350aff33d3fa.mockapi.io',
  '/api/undertale/Characters/',
  {'id': apiid}
);
```

Després de la resposta HTTP, es fa parse del JSON i s’assignen els valors al model:

```dart
List data = json.decode(responseBody);
gif = data[0]['gif'];
name = data[0]['name'];
specie = data[0]['specie'];
location = data[0]['location'];
description = data[0]['description'];
```

## Com es carrega la llista de personatges

La pantalla principal crea una llista inicial d’IDs i la mostra amb ListView.builder. Això permet renderitzar les targetes de forma eficient:

```dart
List<Character> characters = [
  Character('1'),
  Character('2'),
  Character('3'),
  Character('4'),
  Character('5'),
];

return ListView.builder(
  itemCount: characters.length,
  itemBuilder: (context, int) {
    return CharacterCard(characters[int]);
  },
);
```

A cada targeta, el GIF es carrega a initState i s’anima la transició entre placeholder i imatge real:

```dart
void initState() {
  super.initState();
  fetchGif();
}

AnimatedCrossFade(
  firstChild: placeholder,
  secondChild: digimonGif,
  crossFadeState: renderURL == null
      ? CrossFadeState.showFirst
      : CrossFadeState.showSecond,
  duration: const Duration(milliseconds: 1000),
)
```

## Navegació i actualització de dades

En entrar al detall d’un personatge, la navegació espera el retorn. Quan l’usuari torna enrere, la targeta es reconstrueix per reflectir canvis (per exemple, el rating):

```dart
Future<void> showCharacterDetailPage() async {
  await Navigator.of(context).push(
    MaterialPageRoute(builder: (context) {
      return CharacterDetailPage(character);
    }),
  );

  if (!mounted) return;
  setState(() {});
}
```

També hi ha navegació cap al formulari per afegir personatges, retornant un objecte nou al llistat:

```dart
Character newCharacter = await Navigator.of(context).push(
  MaterialPageRoute(
    builder: (BuildContext context) => const AddCharacterFormPage(),
  ),
);
characters.add(newCharacter);
setState(() {});
```

## Millores visuals aplicades

Després d’analitzar el codi base, s’han aplicat canvis visuals per fer l’app més atractiva, amb una línia retro inspirada en Undertale: fons negre, panells foscos, marcs blancs, accent groc i tipografies pixel.

```dart
static const Color _bgColor = Color(0xFF000000);
static const Color _panelColor = Color(0xFF111111);
static const Color _borderColor = Color(0xFFFFFFFF);
static const Color _accentColor = Color(0xFFFFD447);
```

S’ha afegit també una transició Hero entre llista i detall i un sistema de valoració amb Slider + validació:

```dart
void updateRating() {
  if (_sliderValue < 5) {
    _ratingErrorDialog();
  } else {
    setState(() {
      widget.character.rating = _sliderValue.toInt();
    });
  }
}
```
