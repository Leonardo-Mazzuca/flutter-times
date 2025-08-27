



import 'package:app/model/team.dart';
import 'package:flutter/material.dart';

class TeamCard extends StatelessWidget {

  final Team team;
  const TeamCard({required this.team});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: (
        Row(
          children: [
            Image.asset(team.image),
            SizedBox(),
            Text(team.name),
            SizedBox(),
            Icon(Icons.arrow_right)
          ],
        )
      ),
    );
  }
}