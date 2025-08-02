import 'package:chat_app/utilities/bottom_nav_bar.dart';
import 'package:chat_app/utilities/firebase_storage.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

//DISPLAYS INDIVIDUAL USER MESSAGES

class MessagePage extends StatelessWidget {
  MessagePage({
    super.key,
    required this.receiverEmail,
    required this.receiverID,
  });

  final TextEditingController userMessageText = TextEditingController();
  final FirestoreService _firestoreService = FirestoreService();
  final firestore = FirebaseFirestore.instance;
  final currentUser = FirebaseAuth.instance.currentUser;
  final String receiverEmail;
  final String receiverID;


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(receiverEmail)),
      bottomNavigationBar: MyNavBar(),
      body: SafeArea(
        child: Column(
          children: [
            SingleChildScrollView(
              child: Column(
                children: [
                  StreamBuilder(
                    //requires the receiver and senders uid.
                    stream: _firestoreService.getMessages(
                      currentUser!.uid,
                      receiverID,
                    ),
                    builder: (context, snapshot) {
                      if (snapshot.hasError) {
                        Center(child: Text("Error Encountered"));
                      }
                      if (snapshot.connectionState == ConnectionState.waiting) {
                        return CircularProgressIndicator();
                      }
                      return ListView(
                        children:
                            snapshot.data!.docs
                                .map((doc) => _buildMessageItem(doc))
                                .toList(),
                      );
                    },
                  ),
                ],
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  children: [
                    Expanded(child: TextField(controller: userMessageText)),
                    IconButton.outlined(
                      onPressed: sendMessage(receiverID, userMessageText.text),
                      icon: Icon(Icons.arrow_circle_right_outlined),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  //send message function
  sendMessage(receiverID, message) async {
    //avoids sending empty messages
    if (userMessageText.text.isNotEmpty) {
      await _firestoreService.sendMessage(receiverID, message);
      userMessageText.clear();
    } else {
      AlertDialog(
        title: Text("This action is not permitted"),
        actions: [OutlinedButton(onPressed: () {}, child: Text('Agreed'))],
      );
    }
  }

  //returns all messages between two users
  Widget _buildMessageItem(DocumentSnapshot doc) {
    Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
    //check who sent the message
    bool isCurrentUser = data['sender ID'] == currentUser?.uid;
    //align the messages accordingly
    var alignment =
        isCurrentUser ? Alignment.centerLeft : Alignment.centerRight;

    return Container(alignment: alignment, child: Text(data['message']));
  }
}
