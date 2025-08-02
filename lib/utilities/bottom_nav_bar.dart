import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';


class MyNavBar extends StatefulWidget {
  const MyNavBar({super.key});

  @override
  State<MyNavBar> createState() => _MyNavBarState();
}

class _MyNavBarState extends State<MyNavBar> {
  void signOut() {
    AlertDialog(
      title: Text("You are about to log out!"),
      actions: [
        TextButton(
            onPressed: () {
              FirebaseAuth.instance.signOut();
            },
            child: Text("Accept")),
        TextButton(onPressed: () {}, child: Text("Decline"))
      ],
    );
    Navigator.pushReplacementNamed(context, 'login_page');
  }

  @override
  void setState(VoidCallback fn) {
    // TODO: implement setState
    super.setState(fn);
    signOut();
  }

  @override
  void dispose() {
    signOut();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(4),
        child: Container(
          width: MediaQuery.sizeOf(context).width,
          padding: const EdgeInsets.all(8),
          margin: const EdgeInsets.symmetric(horizontal: 8),
          decoration: const BoxDecoration(
            borderRadius: BorderRadius.all(Radius.circular(12)),
            color: Colors.white70,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              MyIconBtn(
                icon: const Icon(
                  Icons.home,
                ),
                onPressed: () {
                  Navigator.of(context).pop;
                  Navigator.pushNamed(context, 'donor_page');
                },
              ),

              MyIconBtn(
                  icon: const Icon(Icons.perm_identity_outlined),
                  onPressed: () {
                    Navigator.of(context).pop;
                    Navigator.pushNamed(context, 'profile_page');
                  }),
              
              MyIconBtn(icon: Icon(Icons.logout), onPressed: () => signOut())
            ],
          ),
        ),
      ),
    );
  }
}
// ignore_for_file: file_names

// ignore: must_be_immutable
class MyIconBtn extends StatefulWidget {
  final Icon icon;
  Function()? onPressed;

  MyIconBtn({super.key, required this.icon, required this.onPressed});

  @override
  State<MyIconBtn> createState() => _MyIconBtnState();
}

class _MyIconBtnState extends State<MyIconBtn> {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
        height: 36,
        width: 36,
        child: IconButton(
            onPressed: widget.onPressed,
            icon: widget.icon,
            color: Colors.redAccent));
  }
}
