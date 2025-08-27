import 'package:app/data/team_repository.dart';
import 'package:app/routes.dart';
import 'package:app/widgets/team-card.dart';
import 'package:flutter/material.dart';

class TeamList extends StatefulWidget {
  const TeamList({super.key});

  @override
  State<TeamList> createState() => _TeamListState();
}

class _TeamListState extends State<TeamList> {
  @override
  Widget build(BuildContext context) {
    final repository = TeamRepository();
    return Scaffold(
      appBar: AppBar(title: Center(child: Text("Escolha seu time"))),
      body: FutureBuilder(
        future: repository.fetchTeams(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return const Center(child: Text('Erro ao carregar times'));
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text('Nenhum time encontrad'));
          } else {
            final teams = snapshot.data!;
            return ListView.builder(
              itemCount: teams.length,
              itemBuilder: (context, index) {
                final team = teams[index];
                return GestureDetector(
                  onTap: () {
                    Navigator.pushNamed(
                      context,
                      Routes.team, // nome da rota
                    );
                  },
                  child: TeamCard(team: team),
                );
              },
            );
          }
        },
      ),
    );
  }
}
