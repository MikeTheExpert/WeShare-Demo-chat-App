import 'package:flutter/material.dart';

class EditableProfileCard extends StatelessWidget {
  final String data;
  final String fieldName;
  final Function() editData;

  const EditableProfileCard({
    super.key,
    required this.data,
    required this.fieldName,
    required this.editData,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      shadowColor: Colors.black26,
      elevation: 12.0,
      shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: BorderSide(color: Colors.black, width: 2)),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              IconButton(
                onPressed: editData,
                icon: const Icon(Icons.settings),
              ),
            ],
          ),
          Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(fieldName),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(data),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class ProfileCard extends StatelessWidget {
  final String data;
  final String fieldName;

  const ProfileCard({
    super.key,
    required this.data,
    required this.fieldName,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      shadowColor: Colors.black26,
      elevation: 12.0,
      shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: BorderSide(color: Colors.black, width: 2)),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(fieldName),
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(data),
          ),
        ],
      ),
    );
  }
}
