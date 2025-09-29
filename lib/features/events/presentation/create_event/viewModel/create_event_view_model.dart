import 'package:event_app/features/events/domain/use_cases/add_event_use_case.dart';
import 'package:event_app/features/events/presentation/create_event/viewModel/create_event_states.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:intl/intl.dart';

import '../../../domain/entities/event.dart';

@injectable
class CreateEventViewModel extends Cubit<CreateEventStates> {
  final AddEventUseCase addEventUseCase;

  CreateEventViewModel({required this.addEventUseCase})
      : super(CreateEventInitial());

  final TextEditingController titleController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  int selectedIndex = 0;
  bool isFormSubmitted = false;

  String formattedDate = '';
  String formattedTime = '';

  String imageUrl = '';
  List<Map<String, IconData>> categories = [];

  void addEvent() {
    isFormSubmitted = true;
    emit(CreateEventLoading());

    try {
      if (formKey.currentState!.validate() &&
          formattedDate.isNotEmpty &&
          formattedTime.isNotEmpty) {
        final eventModel = Event(
          title: titleController.text,
          imagePath: imageUrl.isNotEmpty ? imageUrl : "assets/images/default.png",
          timeOfDay: formattedTime,
          description: descriptionController.text,
          categoryName: categories.isNotEmpty
              ? categories[selectedIndex].keys.first
              : "Other",
          date: DateFormat('dd/MM/yyyy').parse(formattedDate),
        );

        addEventUseCase.invoke(eventModel);
        emit(CreateEventSuccess("Event created successfully"));
      } else {
        emit(CreateEventFailure("Please fill all required fields."));
      }
    } catch (e) {
      emit(CreateEventFailure(e.toString()));
    }
  }

  void resetForm() {
    titleController.clear();
    descriptionController.clear();
    formattedDate = '';
    formattedTime = '';
    imageUrl = '';
    selectedIndex = 0;
    isFormSubmitted = false;
    emit(CreateEventInitial());
  }
}
