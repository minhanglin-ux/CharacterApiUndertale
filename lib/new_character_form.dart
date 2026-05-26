import 'package:flutter/material.dart';
import 'characters.dart';

// =====================
//     FORMULARIO
// =====================
// ------------------------------
//  Alta de personaje
// ------------------------------
// Captura datos manuales y devuelve el resultado al listado.
class AddCharacterFormPage extends StatefulWidget {
  const AddCharacterFormPage({super.key});

  @override
  // ignore: library_private_types_in_public_api
  _AddCharacterFormPageState createState() => _AddCharacterFormPageState();
}

class _AddCharacterFormPageState extends State<AddCharacterFormPage> {
  // ------------------------------
  //    Estado del formulario
  // ------------------------------
  // Clave y controladores para validar y extraer cada campo.
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _specieController = TextEditingController();
  final TextEditingController _locationController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Add New Character'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: <Widget>[
              TextFormField(
                controller: _nameController,
                decoration: const InputDecoration(labelText: 'Name'),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter a name';
                  }
                  return null;
                },
              ),
              TextFormField(
                controller: _specieController,
                decoration: const InputDecoration(labelText: 'Specie'),
              ),
              TextFormField(
                controller: _locationController,
                decoration: const InputDecoration(labelText: 'Location'),
              ),
              TextFormField(
                controller: _descriptionController,
                decoration: const InputDecoration(labelText: 'Description'),
                maxLines: 3,
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  // Se valida antes de construir y retornar el personaje.
                  if (_formKey.currentState!.validate()) {
                    // Build a new Character and return it to the caller
                    final newCharacter = Character(DateTime.now().millisecondsSinceEpoch.toString())
                      ..name = _nameController.text
                      ..specie = _specieController.text
                      ..location = _locationController.text
                      ..description = _descriptionController.text;

                    Navigator.pop(context, newCharacter);
                  }
                },
                child: const Text('Submit'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}