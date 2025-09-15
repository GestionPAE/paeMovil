// ignore_for_file: file_names


import 'package:flutter/material.dart';
import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:pae_app/config/AppColors.dart';
import 'package:pae_app/pages/Camara/Camara.dart';
import 'package:pae_app/pages/Fotos/Fotos.dart';
import 'package:pae_app/pages/Intituciones/Instituciones.dart';
import 'package:pae_app/pages/Reportes/Reportes.dart';

class Homepages extends StatefulWidget {
  const Homepages({super.key});

  @override
  State<Homepages> createState() => _HomepagesState();
}

class _HomepagesState extends State<Homepages> {
  int _page = 0;
  final GlobalKey<CurvedNavigationBarState> _bottomNavigationKey = GlobalKey();

  // 👇 Aquí defines tus páginas
  final List<Widget> _pages = [
    const Instituciones(), // tu vista importada
    const Reportes(),
    const Fotos(),
    const Camara(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: CurvedNavigationBar(
        key: _bottomNavigationKey,
        index: _page,
        items: <Widget>[
          Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center, // 👈 centra vertical
            crossAxisAlignment:
                CrossAxisAlignment.center, // 👈 centra horizontal
            children: [
              const Icon(Icons.local_dining, size: 30, color: Colors.white),
              if (_page != 0)
                const Text(
                  "Restaurantes",
                  style: TextStyle(fontSize: 10, color: Colors.white),
                  textAlign: TextAlign.center,
                ),
            ],
          ),
          Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const Icon(Icons.stacked_bar_chart,
                  size: 30, color: Colors.white),
              if (_page != 1)
                const Text(
                  "Reportes",
                  style: TextStyle(fontSize: 10, color: Colors.white),
                  textAlign: TextAlign.center,
                ),
            ],
          ),
          Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const Icon(Icons.photo, size: 30, color: Colors.white),
              if (_page != 2)
                const Text(
                  "Galeria",
                  style: TextStyle(fontSize: 10, color: Colors.white),
                  textAlign: TextAlign.center,
                ),
            ],
          ),
          Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const Icon(Icons.camera_alt_outlined,
                  size: 30, color: Colors.white),
              if (_page != 2)
                const Text(
                  "Camara",
                  style: TextStyle(fontSize: 10, color: Colors.white),
                  textAlign: TextAlign.center,
                ),
            ],
          ),
        ],
        color: AppColors.primary,
        buttonBackgroundColor: AppColors.secondary,
        backgroundColor: AppColors.white,
        animationCurve: Curves.easeInOut,
        animationDuration: const Duration(milliseconds: 300),
        onTap: (index) {
          setState(() {
            _page = index;
          });
        },
        letIndexChange: (index) => true,
      ),

      body: _pages[_page], // 👈 aquí se carga la página según el índice
    );
  }
}
