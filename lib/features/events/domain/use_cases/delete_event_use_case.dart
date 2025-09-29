import 'package:event_app/features/events/domain/repositories/events_repository.dart';
import 'package:injectable/injectable.dart';

import '../entities/event.dart';

@injectable
class DeleteEventUseCase{
  EventsRepository eventsRepository;
  DeleteEventUseCase({required this.eventsRepository});

   invoke(Event event){
    return eventsRepository.addEvent(event);
  }
}