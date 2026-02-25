import 'package:bloc_de_notas/infastructure/models/notas_model.dart';
import 'package:bloc_de_notas/presentation/screens/notas_screen_detalle.dart';
import 'package:flutter/material.dart';

class NotasLista extends StatelessWidget {
  final List<NotasModel> listaNotas;

  const NotasLista({super.key, required this.listaNotas});

  @override
  Widget build(BuildContext context) {
    /*Es igual que el builder normal solo que este agrega un separador o divider
    entre cada elemento que se agrega a la lista */
    return ListView.separated(
      itemCount: listaNotas.length,
      itemBuilder: (context, index) {
        return ListTile(
          title: Text(
            listaNotas[index].contenido,
            style: TextStyle(fontSize: 18),
          ),
          trailing: Text(
            listaNotas[index].fecha.toString(),
            style: TextStyle(fontSize: 13, fontWeight: FontWeight.w400),
          ),
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => NotasScreenDetalle(nota: listaNotas[index])),
            );
          },
        );
      },
      separatorBuilder: (context, index) => Divider(height: 0),
    );
  }
}
