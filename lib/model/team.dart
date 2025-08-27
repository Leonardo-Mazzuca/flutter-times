class Team {

  final String image;
  final String name;
  final String description;

  Team({
    required this.image,
    required this.name,
    required this.description,
  });

  factory Team.fromJson(Map<String, dynamic> json) {
    return Team(
      name: json['name'],
      description: json['description'],
      image: json['image'],
    );
  }
}
