import 'dart:convert';
import 'dart:io';
import 'dart:async';

// =====================
//      MODELO
// =====================
// ------------------------------
//   Entidad de personaje
// ------------------------------
// Esta clase concentra datos y carga remota del personaje.
class Character {
  final String id;
  String? name;
  String? specie;
  String? location;
  String? description;
  String? gif;
  String? apiid;

  int rating = 10;
  
  Character(this.id);

  // ------------------------------
  //    Carga de datos remotos
  // ------------------------------
  // Obtiene y cachea datos del personaje desde API.
  // Si ya hay GIF cargado, evita repetir la llamada HTTP.
  Future getGifUrl() async {
     if (gif != null) {
       return;
     }

    HttpClient http = HttpClient();
    try {
      apiid = id.toString();

      var uri = Uri.https(
        '69374445f8dc350aff33d3fa.mockapi.io',
        '/api/undertale/Characters/',
        {'id': apiid}
      );

      var request = await http.getUrl(uri);
      var response = await request.close();
      var responseBody = await response.transform(utf8.decoder).join();
      
      // La API retorna una lista; se toma el primer elemento esperado.
      List data = json.decode(responseBody);
      gif = data[0]['gif'];
      name = data[0]['name'];
      specie = data[0]['specie'];
      location = data[0]['location'];
      description = data[0]['description'];

    } catch (e) {
      print(e);
    }
  }
}