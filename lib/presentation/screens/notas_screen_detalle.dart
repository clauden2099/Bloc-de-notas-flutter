import 'package:bloc_de_notas/infastructure/models/notas_model.dart';
import 'package:flutter/material.dart';

class NotasScreenDetalle extends StatelessWidget {
  //Son opcionales
  final NotasModel? nota;
  final Function(NotasModel)? agregar;

  const NotasScreenDetalle({super.key, this.nota, this.agregar});

  @override
  Widget build(BuildContext context) {
    /*Usando el TextEditingController se puede cargar el editingText con un texto 
    inicial si se desea */
    TextEditingController textController;

    if (nota != null) {
      textController = TextEditingController(text: nota?.contenido);
    } else {
      textController = TextEditingController(text: "");
    }

    return Scaffold(
      appBar: AppBar(
        actions: [
          IconButton(onPressed: () {}, icon: Icon(Icons.star_border)),
          IconButton(onPressed: () {}, icon: Icon(Icons.palette)),
          IconButton(onPressed: () {}, icon: Icon(Icons.more_vert)),
        ],
        backgroundColor: const Color(0xFFD500F9),
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: TextField(
        maxLines: null,
        expands: true, //Ocupa todo el esapcio disponible
        //Establece el formato del teclado que se mostrara en pantalla
        //Cuando esta el modo multilinia no aparece el enter así que no se puede 
        //ejecutar el método onSubmitted que se lanza cuando se presiona enter
        keyboardType: TextInputType.multiline,
        style: TextStyle(fontSize: 20),
        decoration: InputDecoration(
          border: InputBorder.none,
          //Da padding al texto dentro del textField
          contentPadding: EdgeInsets.all(10),
        ),
        //Cada que se escribe una letra en el textField se ejecuta el método
        onChanged: (text) {
          /*if (agregar != null) {
            agregar!(NotasModel(contenido: text, fecha: DateTime.now(), id: 5));
          }*/
        },
        //Cuando se da enter en el teclado se ejecuta el método
        onSubmitted: (text) {
          if (agregar != null) {
            agregar!(NotasModel(contenido: text, fecha: DateTime.now()));
          }
        },
        controller: textController,
      ),
    );
  }
}
