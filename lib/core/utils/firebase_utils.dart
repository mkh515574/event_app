import 'package:cloud_firestore/cloud_firestore.dart';

import 'package:event_app/features/events/model/event_model.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:injectable/injectable.dart';

import '../../features/auth/data/models/request/login_request_dto.dart';
import '../../features/auth/data/models/request/register_request_dto.dart';
import '../../features/auth/data/models/respose/auth_response_dto.dart';
import '../../features/auth/data/models/respose/user_dto.dart';

@injectable
@singleton
class FireBaseUtils {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  static CollectionReference<EventModel> getEventsCollection() {
    return FirebaseFirestore.instance
        .collection(EventModel.collectionName)
        .withConverter<EventModel>(
          fromFirestore: (snapshot, _) => EventModel.fromJson(snapshot.data()!),
          toFirestore: (e, _) => e.toJson(),
        );
  }

  static Future<void> addEvent(EventModel event) {
    final user = FirebaseAuth.instance.currentUser;
    DocumentReference<EventModel> doc = getEventsCollection().doc();
    event.id = doc.id;
    event.userId = user!.uid;

    return doc.set(event);
  }

  static Future<void> updateEvent(EventModel event) {
    return getEventsCollection().doc(event.id).update(event.toJson());
  }

  static Future<void> deleteEvent(String eventId) {
    return getEventsCollection().doc(eventId).delete();
  }

  void currentUserData() async {
    final user = FirebaseAuth.instance.currentUser;

    if (user != null) {
      String uid = user.uid;
      if(kDebugMode){
        print("User ID: $uid");

      }
    } else {
      if(kDebugMode){
        print("No user is signed in.");

      }
    }
  }

  Future<AuthResponseDto> signInWithEmailAndPassword(
    LoginRequestDto loginRequestDto,
  ) async {
    try {
      UserCredential userCredential = await _auth.signInWithEmailAndPassword(
        email: loginRequestDto.email!,
        password: loginRequestDto.password!,
      );
      final user = userCredential.user;
      if (user == null) {
        return AuthResponseDto.failure("User is null after sign-in");
      }
      return AuthResponseDto.success(user.uid);
    } on FirebaseAuthException catch (e) {
      switch (e.code) {
        case 'user-not-found':
          return AuthResponseDto.failure("No user found for that email.");
        case 'wrong-password':
          return AuthResponseDto.failure("Wrong password provided.");
        default:
          return AuthResponseDto.failure(e.message ?? "An error occurred");
      }
    } catch (e) {
      return AuthResponseDto.failure(e.toString());
    }
  }

  static CollectionReference<UserDto> getUserCollection() {
    return FirebaseFirestore.instance
        .collection(UserDto.collectionName)
        .withConverter<UserDto>(
      fromFirestore: (snapshot, _) => UserDto.fromJson(snapshot.data()!),
      toFirestore: (user, _) => user.toJson(),
    );
  }

  Future<AuthResponseDto> createAccount(
    RegisterRequestDto registerRequestDto,
  ) async {
    try {
      final userCredential = await _auth.createUserWithEmailAndPassword(
        email: registerRequestDto.email!,
        password: registerRequestDto.password!,
      );

      final firebaseUser = userCredential.user;
      if (firebaseUser == null) {
        return AuthResponseDto.failure("User is null after registration");
      }

      final uid = firebaseUser.uid;



      return AuthResponseDto.success(uid);
    } on FirebaseAuthException catch (e) {
      return AuthResponseDto.failure(e.message ?? 'Registration failed');
    } catch (e) {
      return AuthResponseDto.failure(e.toString());
    }
  }
}
