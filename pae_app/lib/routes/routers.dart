import 'package:flutter/material.dart';
import 'package:pae_app/pages/login/LoginPages.dart';

import '../api/splashAuthLayout.dart';
import '../pages/home/HomePages.dart';
import 'view404.dart';

Map<String, WidgetBuilder> getRutas() {
  return <String, WidgetBuilder>{
    'splas': (BuildContext context) => const SplashScreenPage(),
    'LoginPages': (BuildContext context) => const LoginPages(),
    'HomePages': (BuildContext context) => const Homepages(),
  };
}

Map<String, WidgetBuilder> getNoRutas() {
  return <String, WidgetBuilder>{
    'construccion': (BuildContext context) => const View404(),
  };
}
