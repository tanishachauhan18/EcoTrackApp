class Habit {
  final int id;
  final String title;
  final String description;

  Habit({
    required this.id,
    required this.title,
    required this.description,
  });

  factory Habit.fromJson(Map<String, dynamic> json) {
    return Habit(
      id: json['id'],
      title: json['title'],
      description: json['body'],
    );
  }
}