import 'package:chat_app/utilities/bottom_nav_bar.dart';
import 'package:chat_app/utilities/user_tiles.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import '../utilities/firebase_storage.dart';
import 'message_page.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  final FirestoreService _firestoreService = FirestoreService();
  final _currentUser = FirebaseAuth.instance.currentUser;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: MyNavBar(),
      body: SingleChildScrollView(
        //returns a list of current users in the db, except the currently logged in user
        child: StreamBuilder(
          stream: _firestoreService.userDetails(),
          builder: (context, snapshot) {
            if (snapshot.hasData) {
              List requestList = snapshot.data!.docs;
              return ListView.builder(
                itemBuilder: (context, index) {
                  DocumentSnapshot documentSnapshot = requestList[index];
                  Map<String, dynamic> data =
                      documentSnapshot.data() as Map<String, dynamic>;
                  String userName = data['name'];
                  String userEmail = data['email'];
                  String userAddress = data['address'];
                  String userID = data['uid'];

                  if (_currentUser?.email != userEmail) {
                    return Column(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        SizedBox(height: 10),
                        GestureDetector(
                          child: UserTiles(
                            userAddress: userAddress,
                            userEmail: userEmail,
                            userName: userName,
                          ),
                          onTap:
                              () => Navigator.pushNamed(
                                context,
                                MaterialPageRoute(
                                      builder:
                                          (context) => MessagePage(
                                            receiverEmail: userEmail,
                                            receiverID: userID,
                                          ),
                                    ) as String
                                    ,
                              ),
                        ),
                      ],
                    );
                  } else {
                    Text("You have NO friends!!");
                  }
                  return null;
                },
              );
            } else {
              return SafeArea(
                child: CircularProgressIndicator(
                  semanticsLabel: "Loading Chats",
                ),
              );
            }
          },
        ),
      ),
    );
  }
}
