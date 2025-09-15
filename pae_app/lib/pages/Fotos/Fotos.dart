// ignore_for_file: file_names

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:pae_app/config/AppColors.dart';

class Fotos extends StatelessWidget {
  const Fotos({super.key});

  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Colors.red, // 👈 color de la barra de estado
        statusBarIconBrightness: Brightness.light, // íconos claros
      ),
    );
    return Scaffold(
      appBar: AppBar(
        surfaceTintColor: Colors.transparent, // 👈 evita el cambio de tono
        shadowColor: Colors.black, // suaviza la sombra
        elevation: 3,
        automaticallyImplyLeading: false,
        backgroundColor: AppColors.white,

        centerTitle: true,
        title: Text(
          'Fotos',
          style: TextStyle(color: AppColors.primary),
        ),
      ),
      backgroundColor: Colors.white,
      body: Center(
        child: Text('Fotos'),
      ),
    );
  }
}
