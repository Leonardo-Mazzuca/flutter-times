
import 'package:app/screens/home.dart';
import 'package:app/screens/team-list.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class Routes {

  static const home = "/";
  static const team = "/team";

  static Route<dynamic> generateRoutes(RouteSettings settings) {
    switch (settings.name) {
      case home:
        return MaterialPageRoute(builder: (_)=> Home());
      case team:
        return MaterialPageRoute(builder: (_)=> TeamList());
      default: 
        return MaterialPageRoute(builder: (_) => Scaffold(body: Center(child: Text('Rota não encontrada!'))),);
    }
  }

}

