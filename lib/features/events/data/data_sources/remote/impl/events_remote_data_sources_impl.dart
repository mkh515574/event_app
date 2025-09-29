import 'package:event_app/core/utils/firebase_service.dart';
import 'package:event_app/features/events/data/mapper/add_event_mapper.dart';
import 'package:event_app/features/events/data/mapper/events_mapper.dart';

import 'package:injectable/injectable.dart';

import '../../../../domain/entities/event.dart';
import '../../../models/event_dto.dart';
import '../events_remote_data_sources.dart';

@Injectable(as: EventsRemoteDataSources)
class EventsRemoteDataSourcesImpl extends EventsRemoteDataSources {
  FirebaseService firebaseService;
  EventsRemoteDataSourcesImpl({required this.firebaseService});

  @override
  Future<List<Event>> getEvents() async {
    // TODO: implement getEvents

    var response = firebaseService.getCollection<EventDto>(
      collection: EventDto.collectionName,
      fromJson: (data, docId) => EventDto.fromJson(data),
      toJson: (event) => event.toJson(),
    );

    final snapshot = await response.get();

    return snapshot.docs.map((doc) => doc.data().toEvent()).toList();
  }

  @override
  Future<void> addEvent(Event event) async {
    return await firebaseService.setDocument<EventDto>(
      collection: EventDto.collectionName,
      docId: event.id,
      data: event.toEventDto(),
      toJson: (eventDto) => eventDto.toJson(),
      fromJson: (data, docId) => EventDto.fromJson(data),
    );
  }

  @override
  Future<void> updateEvent(Event event) async {

    if (event.id.isEmpty) {
      throw Exception("Event ID is required for update");
    }

    return await firebaseService.setDocument<EventDto>(
      collection: EventDto.collectionName,
      docId: event.id,
      data: event.toEventDto(),
      toJson: (dto) => dto.toJson(),
      fromJson: (data, docId) => EventDto.fromJson(data),
    );
  }
  @override
  Future<void> deleteEvent(String eventId) async {
    await firebaseService.deleteDocument(
      collection: EventDto.collectionName,
      docId: eventId,
    );
  }

}
