import 'package:bloc_de_notas/presentation/screens/notas_screen.dart';
import 'package:flutter/material.dart';
import 'package:intl/date_symbol_data_local.dart';

void main() async{
  //Establece el idioma de las fechas
  WidgetsFlutterBinding.ensureInitialized();
  await  initializeDateFormatting('es_MX', null);
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: NotasScreen(),
    );
  }
}
