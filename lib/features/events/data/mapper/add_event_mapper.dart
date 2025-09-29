
import '../../domain/entities/event.dart';
import '../models/event_dto.dart';

extension AddEventMapper on Event {
  EventDto toEventDto() {
    return EventDto(
      id: id,
      imagePath: imagePath,
      title: title,
      timeOfDay: timeOfDay,
      description: description,
      categoryName: categoryName,
      date: date,
      userId: userId,
      isFavorite: isFavorite,

    );
  }
}
