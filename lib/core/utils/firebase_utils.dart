import 'package:cloud_firestore/cloud_firestore.dart';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:injectable/injectable.dart';

import '../../features/auth/data/models/request/register_request_dto.dart';
import '../../features/auth/data/models/respose/auth_response_dto.dart';
import '../../features/auth/data/models/respose/user_dto.dart';

@injectable
@singleton
class FireBaseUtils {
  final FirebaseAuth _auth = FirebaseAuth.instance;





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
