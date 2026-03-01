import 'package:bloc_de_notas/infastructure/models/notas_model.dart';
import 'package:bloc_de_notas/presentation/screens/notas_screen_detalle.dart';
import 'package:flutter/material.dart';

class NotasLista extends StatelessWidget {
  final List<NotasModel> listaNotas;
  final Function(Map<String, dynamic>)? agregar;

  const NotasLista({super.key, required this.listaNotas, this.agregar});

  @override
  Widget build(BuildContext context) {
    /*Es igual que el builder normal solo que este agrega un separador o divider
    entre cada elemento que se agrega a la lista */
    return ListView.separated(
      itemCount: listaNotas.length,
      itemBuilder: (context, index) {
        final nota = listaNotas[index];
        return ListTile(
          title: Text(
            listaNotas[index].titulo,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(fontSize: 18),
          ),
          trailing: Text(
            listaNotas[index].fecha.toString(),
            style: TextStyle(fontSize: 13, fontWeight: FontWeight.w400),
          ),
          onTap: () async {
            final resultado = await Navigator.push<Map<String, dynamic>>(
              context,
              MaterialPageRoute(
                builder: (_) => NotasScreenDetalle(nota: nota, index: index),
              ),
            );

            if (resultado != null && agregar != null) {
              agregar!(resultado);
            }
          },
        );
      },
      separatorBuilder: (context, index) => Divider(height: 0),
    );
  }
}
