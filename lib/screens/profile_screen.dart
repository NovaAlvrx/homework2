import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class ProfileScreen extends StatefulWidget {
  @override
  _ProfileScreenState createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final auth = FirebaseAuth.instance;

  final firstController = TextEditingController();
  final lastController = TextEditingController();
  final roleController = TextEditingController();

  bool loading = true;

  Future<void> loadData() async {
    final uid = auth.currentUser!.uid;

    final doc = await FirebaseFirestore.instance
        .collection("users")
        .doc(uid)
        .get();

    firstController.text = doc["firstName"];
    lastController.text = doc["lastName"];
    roleController.text = doc["role"];

    setState(() => loading = false);
  }

  Future<void> save() async {
    final uid = auth.currentUser!.uid;

    FirebaseFirestore.instance
        .collection("users")
        .doc(uid)
        .update({
      "firstName": firstController.text.trim(),
      "lastName": lastController.text.trim(),
      "role": roleController.text.trim(),
    });
  }

  @override
  void initState() {
    super.initState();
    loadData();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Profile")),
      body: loading
          ? Center(child: CircularProgressIndicator())
          : Padding(
              padding: EdgeInsets.all(20),
              child: Column(
                children: [
                  TextField(controller: firstController),
                  SizedBox(height: 10),
                  TextField(controller: lastController),
                  SizedBox(height: 10),
                  TextField(controller: roleController),
                  SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: save,
                    child: Text("Save Changes"),
                  )
                ],
              ),
            ),
    );
  }
}