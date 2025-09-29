import 'package:event_app/features/events/domain/repositories/events_repository.dart';
import 'package:injectable/injectable.dart';

import '../entities/event.dart';

@injectable
class GetEventsUseCase{
  EventsRepository eventsRepository;
  GetEventsUseCase({required this.eventsRepository});

  Future<List<Event>> invoke(){
    return eventsRepository.getEvents();
  }
}