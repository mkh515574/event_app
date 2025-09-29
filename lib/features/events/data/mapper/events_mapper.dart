
import '../../domain/entities/event.dart';
import '../models/event_dto.dart';

extension EventsMapper on EventDto {
  Event toEvent() {
    return Event(
      title: title,
      id: id,
      isFavorite: isFavorite,
      userId: userId,
      imagePath: imagePath,
      timeOfDay: timeOfDay,
      description: description,
      categoryName: categoryName,
      date: date,
    );
  }
}
