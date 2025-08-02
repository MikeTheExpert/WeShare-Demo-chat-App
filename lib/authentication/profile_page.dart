import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import '../utilities/bottom_nav_bar.dart';
import '../utilities/firebase_storage.dart';
import 'profile_card.dart';

//DISPLAY & WRITE
class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<StatefulWidget> createState() => _ProfilePage();
}

class _ProfilePage extends State<ProfilePage> {
  final currentUser = FirebaseAuth.instance.currentUser!;
  final FirestoreService _firestoreService = FirestoreService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Center(
            child: Text(
              "Profile Page",
              textAlign: TextAlign.center,
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
        ),
      ),
      bottomNavigationBar: const MyNavBar(),
      body: SingleChildScrollView(
          child: StreamBuilder(
              stream: FirebaseFirestore.instance
                  .collection('users')
                  .doc(currentUser.email)
                  .snapshots(),
              builder: (context, snapshot) {
                if (snapshot.hasData) {
                  final userData =
                  snapshot.data?.data() as Map<String, dynamic>;
                  String userName = userData['name'];
                  String userEmail = userData['email'];
                  String userAddress = userData['address'];

                  return Column(
                    children: [
                      SizedBox(
                        height: 10,
                      ),
                      EditableProfileCard(
                        data: userName,
                        fieldName: 'Username',
                        editData: () => editData('name'),
                      ),
                      SizedBox(
                        height: 10,
                      ),
                      ProfileCard(data: userEmail, fieldName: "Email"),
                      SizedBox(
                        height: 10,
                      ),
                      EditableProfileCard(
                        data: userAddress,
                        fieldName: 'Address',
                        editData: () => editData('address'),
                      ),
                      SizedBox(
                        height: 10,
                      ),
                    ],
                  );
                } else {
                  return SafeArea(
                    child: Center(child: const CircularProgressIndicator()),
                  );
                }
              })),
    );
  }

  Future editData(String field) async {
    String newValue = "";
    await showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text("Edit $field"),
        content: TextField(
          autofocus: true,
          textCapitalization: TextCapitalization.sentences,
          decoration: InputDecoration(
            hintText: "Enter new $field",
            hintStyle: const TextStyle(color: Colors.grey),
          ),
          onChanged: (value) {
            newValue = value;
          },
        ),
        actions: [
          //cancel button
          TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Cancel")),
          //save button
          TextButton(
              onPressed: () => Navigator.of(context).pop(newValue),
              child: const Text("Save"))
        ],
      ),
    );
    //update field in firestore
    if (newValue.trim().isNotEmpty) {
      await _firestoreService.userDb
          .doc(currentUser.email)
          .update({field: newValue});
    }
  }
}
