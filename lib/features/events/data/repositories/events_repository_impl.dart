

import 'package:injectable/injectable.dart';

import '../../domain/entities/event.dart';
import '../../domain/repositories/events_repository.dart';
import '../data_sources/remote/events_remote_data_sources.dart';

@Injectable(as: EventsRepository)
class EventsRepositoryImpl implements EventsRepository{
  EventsRemoteDataSources remoteDataSources;
  EventsRepositoryImpl({required this.remoteDataSources});

  @override
  Future<List<Event>> getEvents() {
    // TODO: implement getEvents
    return remoteDataSources.getEvents();
  }

  @override
  Future<void> addEvent(Event event) {
    // TODO: implement addEvent
    return remoteDataSources.addEvent(event);

  }

  @override
  Future<void> deleteEvent(String eventId) {
    // TODO: implem
    return remoteDataSources.deleteEvent(eventId);

  }

  @override
  Future<void> updateEvent(Event event) {
    // TODO: implement updateEvent
    return remoteDataSources.updateEvent(event);
  }

}