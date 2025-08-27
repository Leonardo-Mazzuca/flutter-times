import 'dart:convert';
import 'package:app/model/team.dart';
import 'package:flutter/services.dart';

class TeamRepository {
  
  final String jsonPath;
  TeamRepository({this.jsonPath = '/assets/data/teams.json'});

  Future<List<Team>> fetchTeams() async {
    final jsonString = await rootBundle.loadString(jsonPath);
    final List<dynamic> jsonList = json.decode(jsonString);
    return jsonList.map((json) => Team.fromJson(json)).toList();
  }
}