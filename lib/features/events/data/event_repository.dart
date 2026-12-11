
import 'package:cloud_firestore/cloud_firestore.dart';

import '../domain/event.dart';

class EventRepository {
  final FirebaseFirestore? firestore;
  final Future<List<Map<String, dynamic>>> Function()? fetchEvents;

 EventRepository({
  this.firestore,
  this.fetchEvents,
});

  Future<List<Event>> getEvents() async {
    final documents = fetchEvents != null
        ? await fetchEvents!()
        : await _fetchFromFirestore();

    return documents.map((data) {
      return Event.fromJson(data);
    }).toList();
  }

  Future<List<Map<String, dynamic>>> _fetchFromFirestore() async {
    final db = firestore ?? FirebaseFirestore.instance;
    final snapshot = await db.collection('events').get();

    return snapshot.docs.map((document) {
      final data = document.data();

      return {
        'id': document.id,
        'name': data['name'],
        'location': data['location'],
        'date': data['date'],
        'description': data['description'],
      };
    }).toList();
  }
}
