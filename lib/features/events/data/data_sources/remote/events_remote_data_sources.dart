
import '../../../domain/entities/event.dart';

abstract class EventsRemoteDataSources{

  Future<List<Event>> getEvents();
  Future<void> addEvent(Event event);
  Future<void> updateEvent(Event event);
  Future<void> deleteEvent(String eventId);

}