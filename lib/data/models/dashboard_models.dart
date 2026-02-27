class GameCategory {
  final String name;
  final String icon; // emoji fallback until real assets added
  final String color;

  const GameCategory({
    required this.name,
    required this.icon,
    required this.color,
  });
}

class GameItem {
  final String id;
  final String name;
  final String? imagePath; // nullable – placeholder shown when null
  final String category;
  final String? label;

  const GameItem({
    required this.id,
    required this.name,
    this.imagePath,
    required this.category,
    this.label,
  });
}

class FantasyLeague {
  final String name;
  final String? imagePath;
  final bool isActive;

  const FantasyLeague({
    required this.name,
    this.imagePath,
    this.isActive = false,
  });
}

class MatchCard {
  final String team1Name;
  final String team1Short;
  final String team2Name;
  final String team2Short;
  final String date;
  final String countdown;
  final bool isOngoing;

  const MatchCard({
    required this.team1Name,
    required this.team1Short,
    required this.team2Name,
    required this.team2Short,
    required this.date,
    required this.countdown,
    this.isOngoing = true,
  });
}
