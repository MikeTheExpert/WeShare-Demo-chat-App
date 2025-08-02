import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../chatPages/message.dart';

class FirestoreService {
  final CollectionReference userDb = FirebaseFirestore
      .instance
      .collection(
    'users'
  );

  final firestore = FirebaseFirestore.instance;
  final currentUser = FirebaseAuth.instance.currentUser;

  //CREATE USER
  Future<void> regUser(name, email, address) {
    return userDb.add({'name': name, 'email': email, 'address': address});
  }

  //Send Message Functionality... might move to a different page
  Future sendMessage(String receiverID, message) async {
    final currentUserID = currentUser!.uid;
    final currentUserEmail = currentUser!.email!;
    Timestamp timestamp = Timestamp.now();

    Message newMessage = Message(
      message: message,
      receiverID: receiverID,
      senderID: currentUserID,
      timestamp: timestamp,
      senderEmail: currentUserEmail,
    );

    //Creates a documentId using the ids of two users
    List<String> ids = [currentUserID, receiverID];
    ids.sort();
    String collectionDocId = ids.join('_');

    //Adds the message to firebase Storage
    await firestore
        .collection('chat_room')
        .doc(collectionDocId)
        .collection('chat')
        .add(newMessage.toMap());
  }

  // Retrieve messages
  Stream<QuerySnapshot> getMessages(String userID, destinationID) {
    List<String> ids = [userID, destinationID];
    ids.sort();
    String collectionDocID = ids.join('_');
    return firestore
        .collection('chat_room')
        .doc(collectionDocID)
        .collection('chat')
        .orderBy('timestamp', descending: false)
        .snapshots();
  }

  //READ User Info
  Stream<QuerySnapshot> userDetails() {
    final userInfo = userDb.orderBy('name', descending: true).snapshots();
    return userInfo;
  }
}
