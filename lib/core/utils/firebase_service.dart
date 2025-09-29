

import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:injectable/injectable.dart';

import '../../features/auth/data/models/request/login_request_dto.dart';
import '../../features/auth/data/models/request/register_request_dto.dart';
import '../../features/auth/data/models/respose/auth_response_dto.dart';
import '../../features/auth/data/models/respose/user_dto.dart';

@injectable
class FirebaseService {
  // Singleton instance
  static final FirebaseService _instance = FirebaseService._internal();

  factory FirebaseService() {
    return _instance;
  }

  FirebaseService._internal();

  // Firebase Instances
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseStorage _storage = FirebaseStorage.instance;

  // ==================== AUTH ====================

  Future<AuthResponseDto> signIn(LoginRequestDto loginRequestDto) async {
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

  Future<AuthResponseDto> signInWithGoogle() async {
    try {
      final GoogleSignInAccount? googleUser = await GoogleSignIn().signIn();
      if (googleUser == null) {
        return AuthResponseDto.failure("Google sign-in cancelled");
      }

      final googleAuth = await googleUser.authentication;
      final credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );

      final userCredential = await FirebaseAuth.instance.signInWithCredential(
        credential,
      );
      final firebaseUser = userCredential.user;
      if (firebaseUser == null) {
        return AuthResponseDto.failure("User is null after sign-in");
      }

      final uid = firebaseUser.uid;

      // Check if user already exists
      final doc = await getDocument(collection: 'Users', docId: uid);
      if (!doc.exists) {

        await setDocument<UserDto>(
          collection: UserDto.collectionName,
          docId: uid,
          data: UserDto(
            userId: uid,
            name: googleUser.displayName!,
            email: googleUser.email,
            createdAt: FieldValue.serverTimestamp().toString(),
          ),
          toJson: (dto) => dto.toJson(),
          fromJson: (data, docId) => UserDto.fromJson(data),
        );

      }

      return AuthResponseDto.success(uid);
    } catch (e) {
      return AuthResponseDto.failure(e.toString());
    }
  }

  /// Register new user

  Future<AuthResponseDto> signUp(RegisterRequestDto registerRequestDto) async {
    try {
      UserCredential userCredential =
      await _auth.createUserWithEmailAndPassword(
        email: registerRequestDto.email!,
        password: registerRequestDto.password!,
      );

      final firebaseUser = userCredential.user;
      if (firebaseUser == null) {
        return AuthResponseDto.failure("User is null after registration");
      }

      final uid = firebaseUser.uid;

      await setDocument<UserDto>(
        collection: UserDto.collectionName,
        docId: uid,
        data: UserDto(
          userId: uid,
          name: registerRequestDto.name!,
          email: registerRequestDto.email!,
          createdAt: FieldValue.serverTimestamp().toString(),
        ),
        toJson: (dto) => dto.toJson(),
        fromJson: (data, docId) => UserDto.fromJson(data),
      );

      return AuthResponseDto.success(uid);
    } on FirebaseAuthException catch (e) {
      return AuthResponseDto.failure(_mapAuthError(e)); // ✅ بدلاً من throw
    } catch (e) {
      return AuthResponseDto.failure(e.toString());
    }
  }


  /// Sign out
  Future<void> signOut() async {
    await _auth.signOut();
  }

  Future<void> fullSignOut(context) async {
    await _auth.signOut();

    final googleSignIn = GoogleSignIn();
    if (await googleSignIn.isSignedIn()) {
      await googleSignIn.signOut();
    }

  }

  User? get currentUser => _auth.currentUser;

  // ==================== FIRESTORE ====================

  Future<void> setDocument<T>({
    required String collection,
    String? docId, // خليه اختياري
    required T data,
    required Map<String, dynamic> Function(T value) toJson,
    required T Function(Map<String, dynamic> data, String documentId) fromJson,
  }) async {
    final ref = _firestore.collection(collection).withConverter<T>(
      fromFirestore: (snapshot, _) => fromJson(snapshot.data()!, snapshot.id),
      toFirestore: (value, _) => toJson(value),
    );

    if (docId == null || docId.isEmpty) {
      // 🟢 لو مفيش docId، خلّي Firestore يولد ID
      await ref.add(data);
    } else {
      // 🟢 لو docId متبعت، استخدمه
      await ref.doc(docId).set(data);
    }
  }

  String generateDocId(String collection) {
    return _firestore.collection(collection).doc().id;
  }


  Future<void> deleteDocument({
    required String collection,
    required String docId,
  }) async {
    await _firestore.collection(collection).doc(docId).delete();
  }
  Future<DocumentSnapshot<Map<String, dynamic>>> getDocument({
    required String collection,
    required String docId,
  }) async {
    return await _firestore.collection(collection).doc(docId).get();
  }

  CollectionReference<T> getCollection<T>({
    required String collection,
    required T Function(Map<String, dynamic> data, String documentId) fromJson,
    required Map<String, dynamic> Function(T value) toJson,
  }) {
    return _firestore.collection(collection).withConverter<T>(
      fromFirestore: (snapshot, _) => fromJson(snapshot.data()!, snapshot.id),
      toFirestore: (value, _) => toJson(value),
    );
  }

  // ==================== STORAGE ====================

  // ==================== Helpers ====================

  String _mapAuthError(FirebaseAuthException e) {
    switch (e.code) {
      case 'user-not-found':
        return 'No user found for that email.';
      case 'wrong-password':
        return 'Wrong password provided.';
      case 'email-already-in-use':
        return 'This email is already in use.';
      case 'invalid-email':
        return 'Invalid email address.';
      default:
        return e.message ?? 'Authentication error occurred.';
    }
  }
}
