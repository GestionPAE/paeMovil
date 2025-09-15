import 'package:flutter/material.dart';

import 'package:provider/provider.dart';

import 'Widgets/notificationService.dart';
import 'api/AllApi.dart';
import 'api/splashAuthLayout.dart';

import 'providers/Usuarios/UsuarioFromProvider.dart';
import 'providers/Usuarios/UsuariosProvider.dart';
import 'routes/routers.dart';
import 'routes/view404.dart';
import 'services/localStorage.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  AllApi.configuteDio();
  await LocalStorage.configurePrefs();
  runApp(AppState());
}

class AppState extends StatelessWidget {
  const AppState({super.key});

  @override
  Widget build(BuildContext context) {
    //print('__________>ZZZZZ');
    return MultiProvider(
      providers: [
        // --------- provider login --------------
        ChangeNotifierProvider(lazy: false, create: (_) => UsuariosProvider()),

        // --------- provider usuarios --------------

        ChangeNotifierProvider(
            lazy: false, create: (_) => UsuariosFromProvider()),
      ],
      child: MyApp(),
    );
  }
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Shop',
      home: SplashScreenPage(),
      initialRoute: 'splas',
      routes: getRutas(),
      scaffoldMessengerKey: NotificationService.msnKey,
      onGenerateRoute: (RouteSettings settings) {
        return MaterialPageRoute(builder: (BuildContext context) => View404());
      },
    );
  }
}
