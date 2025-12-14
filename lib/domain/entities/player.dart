class Player {
  final String id;
  final String name;
  final int score;

  Player({required this.id, required this.name, required this.score});

  Player copyWith({String? id, String? name, int? score}) {
    return Player(
      id: id ?? this.id,
      name: name ?? this.name,
      score: score ?? this.score,
    );
  }
}
