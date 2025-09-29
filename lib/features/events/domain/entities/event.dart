

class Event {
  static const String collectionName = "Events";
  String title;
  String id;
  String? userId;
  String imagePath;
  String description;
  String categoryName;
  DateTime date;
  String timeOfDay;
  bool isFavorite;

  Event({
    required this.title,
    this.id = "",
    this.userId = "",
    required this.imagePath,
    required this.timeOfDay,
    required this.description,
    required this.categoryName,
    required this.date,
    this.isFavorite = false,
  });

  }

