

import 'package:app/routes.dart';
import 'package:flutter/material.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  Future<void> _navigate () async {
      await Future.delayed(const Duration(seconds: 2));
      if(!mounted) return;
      Navigator.pushNamed(context, Routes.team);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Center(child: (Text("Meu time favorito"))),
        actions: [
          IconButton(
          onPressed: _navigate, 
          icon: const Icon(Icons.arrow_right)),
        ]
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Card(
              child: ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.asset(
                "assets/images/default-shield.png",
                width: 200,
                height: 200,
                fit: BoxFit.cover,

              ),
            ),
            ),
            SizedBox(height: 6),
            Text("Ops parece que você ainda não selecionou nenhum time!")
          ],
        ),
      ),
    );
  }
}