import 'package:flutter/material.dart';
import 'package:pae_app/pages/LoginPages.dart';

import '../api/splashAuthLayout.dart';
import 'view404.dart';

Map<String, WidgetBuilder> getRutas() {
  return <String, WidgetBuilder>{
    'splas': (BuildContext context) => SplashScreenPage(),
    'HomePage': (BuildContext context) => LoginPages(),
  };
}

Map<String, WidgetBuilder> getNoRutas() {
  return <String, WidgetBuilder>{
    'construccion': (BuildContext context) => View404(),
  };
}
