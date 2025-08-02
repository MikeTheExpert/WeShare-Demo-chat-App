import 'package:cloud_firestore/cloud_firestore.dart';
//MAP FIRESTORE DATA TO DART OBJECTS

class Messages{
  final String message;
  final String receiverId;
  final String user;
  final String userEmail;
  final Timestamp timestamp;

  Messages({required this.userEmail,
    required this.message,
    required this.receiverId,
    required this.user,
    required this.timestamp});

  Map<String, dynamic> toMap(){
    return {
      'message': message,
      'read': false,
      'receiverId': receiverId,
      'userEmail': userEmail,
      'user': user,
      'timestamp': timestamp,
    };
  }

}
