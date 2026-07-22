class Note {
  String title;
  String description;
  String date;
  bool isFavorite;
  int color;
  Note({
    required this.title,
    required this.description,
    required this.date,
    this.isFavorite = false,
    this.color = 0xFFFFFFFF,
  });

  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'description': description,
      'date': date,
      'isFavorite': isFavorite,
      'color': color,
    };
  }

  factory Note.fromMap(Map<String, dynamic> map) {
    return Note(
      title: map['title'],
      description: map['description'],
      date: map['date'],
      isFavorite: map['isFavorite'] ?? false,
      color: map['color'] ?? 0xFFFFFFFF,
    );
  }
}