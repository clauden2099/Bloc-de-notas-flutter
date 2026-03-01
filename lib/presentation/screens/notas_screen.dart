import 'package:bloc_de_notas/infastructure/models/notas_model.dart';
import 'package:bloc_de_notas/presentation/screens/notas_screen_detalle.dart';
import 'package:bloc_de_notas/presentation/widgets/notas/notas_lista.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class NotasScreen extends StatefulWidget {
  const NotasScreen({super.key});

  @override
  State<NotasScreen> createState() => _NotasScreenState();
}

class _NotasScreenState extends State<NotasScreen> {
  late List<NotasModel> _listaNotas = [
    NotasModel(id: 1, titulo: "Hola", contenido: "Hola", fecha: formatoFecha()),
    NotasModel(id: 2, titulo: "Hola", contenido: "Hola", fecha: formatoFecha()),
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
          /*Cuando hay una lista dentro de una row o column se tiene que definir un ancho o largo
          para que la listview pueda hacer el scroll necesario, en este caso se está indicando
          que el listview use todo esl espacio disponible del column usando el expanded de lo contrario
          marcara un error*/
          Expanded(
            child: NotasLista(
              listaNotas: _listaNotas,
              agregar: (resultado) {
                _manejarResultado(resultado);
              },
            ),
          ),
        ],
      ),
      /*Este es el floating acction button por defecto que se pone a la izquierda*/
      floatingActionButton: FloatingActionButton(
        onPressed: () => _navigateAndDisplaySelection(),
        backgroundColor: const Color(0xFFD500F9),
        foregroundColor: Colors.white,
        //Hace el boton redondo
        shape: CircleBorder(),
        //La imagen del boton
        child: Icon(Icons.add),
      ),
    );
  }

  /// MÉTODO PROFESIONAL DE NAVEGACIÓN
  Future<void> _navigateAndDisplaySelection() async {
    final resultado = await Navigator.push<Map<String, dynamic>>(
      context,
      MaterialPageRoute(builder: (_) => const NotasScreenDetalle()),
    );

    if (!mounted) return;

    _manejarResultado(resultado);
  }

  /// MÉTODO CENTRALIZADO PARA AGREGAR / EDITAR
  void _manejarResultado(Map<String, dynamic>? resultado) {
    if (resultado == null) return;

    setState(() {
      final int? index = resultado["index"];
      final NotasModel nota = resultado["nota"];

      if (index != null) {
        _listaNotas[index] = nota; // Editar
      } else {
        _listaNotas.add(nota); // Nueva
      }
    });
  }

  /*Con este método se le da una forma más legible a la fecha que se maneja en la aplicación
  esta se esta guardando como día - mes - año - hora formato pm-am */
  String formatoFecha() {
    final now = DateTime.now();
    //Aquí es donde se define el formato que tendra la fecha 
    final formato = DateFormat('dd MMM yyyy hh:mm a', 'es_MX').format(now);
    return formato;
  }
}
