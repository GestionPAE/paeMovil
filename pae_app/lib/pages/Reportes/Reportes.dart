// ignore_for_file: file_names

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../config/AppColors.dart';

class Reportes extends StatelessWidget {
  const Reportes({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Colors.white, // 👈 color de la barra de estado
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
          title: const Text(
            'Reportes',
            style: TextStyle(color: AppColors.primary),
          ),
        ),
        backgroundColor: Colors.white,
        body: ListView(
          children: [
            const SizedBox(
              height: 15,
            ),
            ItemsReport(
              size: size,
              color: AppColors.primary,
            ),
            ItemsReport(
              size: size,
              color: AppColors.secondary,
            ),
            ItemsReport(
              size: size,
              color: AppColors.primarySecon,
            ),
            ItemsReport(
              size: size,
              color: AppColors.accent,
            ),
            ItemsReport(
              size: size,
              color: AppColors.primary,
            ),
            ItemsReport(
              size: size,
              color: AppColors.primary,
            ),
            ItemsReport(
              size: size,
              color: AppColors.primary,
            ),
          ],
        ));
  }
}

class ItemsReport extends StatelessWidget {
  final Color color;
  const ItemsReport({
    super.key,
    required this.size,
    required this.color,
  });

  final Size size;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(
          left: size.width * 0.02,
          right: size.width * 0.02,
          bottom: size.width * 0.04),
      width: size.width * 0.95,
      // height: size.height * 0.2,
      decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10),
          boxShadow: const [BoxShadow(color: Colors.grey, blurRadius: 2)]),

      child: ListTile(
        leading: Container(
          width: 75,
          height: 100,
          decoration: BoxDecoration(
              color: color, borderRadius: BorderRadius.circular(10)),
          child: const Icon(
            Icons.description_outlined,
            color: Colors.white,
          ),
        ),
        title: Text('Institucion educativa'),
        subtitle: Text('14 Septiembre 2025'),
        trailing: Icon(Icons.remove_red_eye_outlined),
      ),
    );
  }
}
