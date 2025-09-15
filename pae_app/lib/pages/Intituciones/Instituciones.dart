// ignore_for_file: file_names

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../config/AppColors.dart';

class Instituciones extends StatelessWidget {
  const Instituciones({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Colors.red, // 👈 color de la barra de estado
        statusBarIconBrightness: Brightness.light, // íconos claros
      ),
    );
    return Scaffold(
        backgroundColor: AppColors.white, // 👈 mismo que AppBar
        appBar: AppBar(
          surfaceTintColor: Colors.transparent, // 👈 evita el cambio de tono
          shadowColor: Colors.black, // suaviza la sombra
          elevation: 3,
          automaticallyImplyLeading: false,
          backgroundColor: AppColors.white,

          centerTitle: true,
          title: const Text(
            'Instituciones',
            style: TextStyle(color: AppColors.primary),
          ),
        ),
        body: ListView(
          children: [
            const SizedBox(
              height: 15,
            ),
            Target(
              color: AppColors.inputBorderFocus,
              size: size,
            ),
            Target(color: AppColors.secondary, size: size),
            Target(color: AppColors.accent, size: size),
          ],
        ));
  }
}

class Target extends StatelessWidget {
  final Color color;
  const Target({
    super.key,
    required this.size,
    required this.color,
  });

  final Size size;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(20),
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
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Container(
            margin: const EdgeInsets.only(right: 10),
            width: 100,
            height: 100,
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Icon(
              Icons.apartment,
              color: Colors.white,
              size: 45,
            ),
          ),
          Expanded(
            child: Container(
              alignment: Alignment.centerLeft,
              // color: Colors.blue,
              child: ListTile(
                title: Text(
                  'Intitucion educativa',
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),
                subtitle: Text(
                  'dirección',
                ),
              ),
            ),
          )
        ],
      ),
    );
  }
}
