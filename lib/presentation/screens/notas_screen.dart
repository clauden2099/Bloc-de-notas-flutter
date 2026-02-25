import 'package:bloc_de_notas/infastructure/models/notas_model.dart';
import 'package:bloc_de_notas/presentation/screens/notas_screen_detalle.dart';
import 'package:bloc_de_notas/presentation/widgets/notas/notas_lista.dart';
import 'package:flutter/material.dart';

class NotasScreen extends StatefulWidget {
  const NotasScreen({super.key});

  @override
  State<NotasScreen> createState() => _NotasScreenState();
}

class _NotasScreenState extends State<NotasScreen> {
  List<NotasModel> _listaNotas = [
    NotasModel( contenido: "Primera nota", fecha: DateTime.now()),
    NotasModel( contenido: "Segunda nota", fecha: DateTime.now()),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Icon(Icons.menu),
        title: Text('Mis notas'),
        actions: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Icon(Icons.search),
          ),
        ],
        backgroundColor: const Color(0xFFD500F9),
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: Column(
        children: [
          /*Cuando hay uan lista dentro de una row o column se tiene que definir un ancho o largo
          para que la listview pueda hacer el scroll necesario, en este caso se está indicando
          que el listview use todo esl espacio disponible del column usando el expanded*/
          Expanded(child: NotasLista(listaNotas: _listaNotas)),
        ],
      ),
      /*Este es el floating acction button por defecto que se pone a la izquierda
       */
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => NotasScreenDetalle(
              //Funcón que se ejecuta aquí pero se llama desde el hijo
              agregar: (nuevaNota){
                setState(() {
                  _listaNotas.add(nuevaNota);
                });
              }
            )),
          );
        },
        backgroundColor: const Color(0xFFD500F9),
        foregroundColor: Colors.white,
        //Hace el boton redondo
        shape: CircleBorder(),
        //La imagen del boton
        child: Icon(Icons.add),
      ),
    );
  }
}
