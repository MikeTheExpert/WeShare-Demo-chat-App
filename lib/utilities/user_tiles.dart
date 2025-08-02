import 'package:flutter/material.dart';

class UserTiles extends StatelessWidget{
  final String userName;
  final String userEmail;
  final String userAddress;

  const UserTiles({super.key, required this.userAddress,required this.userEmail, required this.userName});

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Container(
      decoration: BoxDecoration(color: Colors.white70),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Text(userName),
          Text(userEmail, textAlign: TextAlign.end,),
          Text(userAddress),

        ],
      ),
    );
  }

}