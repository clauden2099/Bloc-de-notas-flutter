import 'package:bloc_de_notas/infastructure/models/notas_model.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class NotasScreenDetalle extends StatefulWidget {
  //Son opcionales
  //De esta manera se indica que los parametros son opcionales de envíar
  final NotasModel? nota;
  final int? index;

  const NotasScreenDetalle({super.key, this.nota, this.index});

  @override
  State<NotasScreenDetalle> createState() => _NotasScreenDetalleState();
}

class _NotasScreenDetalleState extends State<NotasScreenDetalle> {
  /*Usando el TextEditingController se puede cargar el editingText con un texto 
    inicial si se desea a demas de que con esta propiedad se puede acceder al texto
    del textFiled*/
  late TextEditingController _textController;
  //Controla se si puede salir del pop
  bool _allowPop = false;

  /*Solo se ejecuta una vez cuando se crea el widget por primera vez */
  @override
  void initState() {
    super.initState();
    _textController = TextEditingController(text: widget.nota?.contenido ?? "");
  }

  //Se ejecuta cuando el widget se destruye
  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    /*El Wrap o envoltorio de PopScope sirve para manejar el regreso de pantalla usando el botón del
    telefono o los gestos de estos, así poder realizar acciones cuando algunos de estos ocurre
     */
    return PopScope(
      /*Esta es la propiedad que permite la navegación hacía atras si es true permite la
      navegación y si es false la bloque y ejecuta la propiedad de onPopInvokedWithResult
      en la cual se puede establecer alguna acción o validación cuando se quiere navegar 
      hacía atras*/
      canPop: _allowPop, // Si es false, bloquea el retroceso automático
      /*Se ejecuta cuando se bloquea la navegación */
      onPopInvokedWithResult: (didPop, result) async {
        /*El parametro indica si ya se realizao el pop o navegación hacía atras */
        if (!didPop) {
          comprobarNota();
        }
      },
      child: Scaffold(
        appBar: AppBar(
          leading: IconButton(
            icon: Icon(Icons.arrow_back),
            onPressed: () {
              comprobarNota();
              /*String texto = _textController.text.trim();
              // Si no escribió nada, no hacemos nada
              if (texto.isEmpty) {
                Navigator.pop(context);
                return;
              }
              // Si está editando
              if (widget.nota != null) {
                // Si no cambió el texto
                if (texto == widget.nota!.contenido) {
                  Navigator.pop(context);
                  return;
                }
                final notaEditada = NotasModel(
                  id: widget.nota!.id,
                  contenido: texto,
                  fecha: DateTime.now(),
                );
                Navigator.pop(context, {
                  "nota": notaEditada,
                  "index": widget.index,
                });
              } else {
                // Nueva nota
                final nuevaNota = NotasModel(
                  id: DateTime.now().millisecondsSinceEpoch,
                  contenido: texto,
                  fecha: DateTime.now(),
                );
                Navigator.pop(context, {"nota": nuevaNota, "index": null});
              }*/
            },
          ),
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
          //Permite hacer líneas en el textFiled de manera indefinida
          maxLines: null,
          //Ocupa todo el esapcio disponible, de esta manera se puede escribir en toda la pantalla si se desea
          expands: true,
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
            //Verifica que la función no sea null en caso de no enviarla
            /*if (agregar != null) {
              agregar!(NotasModel(contenido: text, fecha: DateTime.now()));
            }*/
          },
          //Cuando se da enter en el teclado se ejecuta el método
          /*onSubmitted: (text) {
            if (agregar != null) {
              agregar!(NotasModel(contenido: text, fecha: DateTime.now()));
            }
          },*/
          //Permite controlar el texto que se esta editando en el textFiled
          controller: _textController,
          //focusNode: FocusNode(),
          //Enfoca el teclado en el textFiled
          autofocus: true,
        ),
      ),
    );
  }

  void comprobarNota() {
    /*Obtiene el texto eliminando los espacios en blanco de al inicio y al final de la
    cadena esto quiere decir que si se elimino todo el texto y no hay nada 
    no se ejecutada nada y se dejara tal como esta*/
    String texto = _textController.text.trim();
    // Si no escribió nada, no hacemos nada
    if (texto.isEmpty) {
      Navigator.pop(context);
      return;
    }
    /*Con el método split se utiliza para obtener una lista de string en base a un separador
    el separador puede ser cualquier tipo de caracter o expresión regular y cuando se encuentre
    dicho separador en el string original se regresa una subcadena de los caracteres anteriores
    anteriores a el separador que se econtro así hasta recorrer toda la cadena */
    /*En este caso se indica el separador con saltos de línea así que la primer subacadena
    que se genere con un salto de línea sera el titulo de la nota */
    final lista = texto.split("\n");
    //Obtiene el primer elemento de la lista que sería el titulo de la nota
    String titulo = lista.isNotEmpty ? lista.first.trim() : '';
    //Asinga un máximo de 40 caracteres al titulo
    if(titulo.length > 30){
      //Obitene una cadena de un texto apartir de un inicio y final
      titulo = titulo.substring(0,30);
    }


    // Si está editando
    if (widget.nota != null) {
      // Si no cambió el texto
      if (texto == widget.nota!.contenido) {
        Navigator.pop(context);
        return;
      }
      //Si edito algo
      final notaEditada = NotasModel(
        titulo: titulo,
        id: widget.nota!.id,
        contenido: texto,
        fecha: formatoFecha(),
      );
      Navigator.pop(context, {"nota": notaEditada, "index": widget.index});
    } else {
      // Nueva nota
      final nuevaNota = NotasModel(
        titulo: titulo,
        id: DateTime.now().millisecondsSinceEpoch,
        contenido: texto,
        fecha: formatoFecha(),
      );
      Navigator.pop(context, {"nota": nuevaNota, "index": null});
    }
  }

  String formatoFecha() {
    final now = DateTime.now();
    final formato = DateFormat('dd MMM yyyy hh:mm a', 'es_MX').format(now);
    return formato;
  }
}
