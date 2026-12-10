import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../../../core/app_logger.dart';

typedef CurrentUserId = String? Function();

typedef RegistrationWriter = Future<void> Function(Map<String, dynamic> data);

class RegistrationRepository {
  final FirebaseFirestore? firestore;
  final FirebaseAuth? auth;

  // Dependency injection untuk kebutuhan testing.
  final CurrentUserId? currentUserId;
  final RegistrationWriter? saveRegistration;

  RegistrationRepository({
    this.firestore,
    this.auth,
    this.currentUserId,
    this.saveRegistration,
  });

  Future<void> register({
    required String eventId,
    required String eventName,
    required String name,
    required String email,
  }) async {
    AppLogger.info('Event registration process started.');

    final String? userId = currentUserId != null
        ? currentUserId!()
        : (auth ?? FirebaseAuth.instance).currentUser?.uid;

    if (userId == null) {
      throw StateError('Pengguna harus login untuk mendaftar event.');
    }

    try {
      final data = <String, dynamic>{
        'eventId': eventId,
        'eventName': eventName,
        'userId': userId,
        'name': name.trim(),
        'email': email.trim(),
        'registeredAt': FieldValue.serverTimestamp(),
      };

      if (saveRegistration != null) {
        await saveRegistration!(data);
      } else {
        await (firestore ?? FirebaseFirestore.instance)
            .collection('rsvp')
            .add(data);
      }

      AppLogger.info('Event registration successful.');
    } on FirebaseException catch (e, stackTrace) {
      AppLogger.error(
        'Firebase registration failed.',
        error: e,
        stackTrace: stackTrace,
      );

      throw Exception('Firebase error: ${e.code} - ${e.message}');
    } catch (e, stackTrace) {
      AppLogger.error(
        'Event registration failed.',
        error: e,
        stackTrace: stackTrace,
      );

      rethrow;
    }
  }
}
