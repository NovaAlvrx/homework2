import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class SettingsScreen extends StatefulWidget {
  @override
  _SettingsScreenState createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  final auth = FirebaseAuth.instance;

  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final dobController = TextEditingController();

  bool loading = true;

  Future<void> loadData() async {
    final uid = auth.currentUser!.uid;

    final doc = await FirebaseFirestore.instance
        .collection("users")
        .doc(uid)
        .get();

    emailController.text = auth.currentUser!.email!;

    dobController.text = (doc.data() != null && doc.data()!.containsKey("dob"))
        ? doc["dob"]
        : "";

    setState(() => loading = false);
  }

  Future<void> updateEmail() async {
    await auth.currentUser!.updateEmail(emailController.text.trim());
  }

  Future<void> updatePassword() async {
    await auth.currentUser!.updatePassword(passwordController.text.trim());
  }

  Future<void> updateDOB() async {
    final uid = auth.currentUser!.uid;

    await FirebaseFirestore.instance
        .collection("users")
        .doc(uid)
        .update({"dob": dobController.text.trim()});
  }

  Future<void> logout() async {
    await auth.signOut();
    Navigator.pushReplacementNamed(context, "/login");
  }

  @override
  void initState() {
    super.initState();
    loadData();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Settings")),
      body: loading
          ? Center(child: CircularProgressIndicator())
          : Padding(
              padding: EdgeInsets.all(20),
              child: ListView(
                children: [
                  Text("Change Email"),
                  TextField(controller: emailController),
                  ElevatedButton(onPressed: updateEmail, child: Text("Update Email")),
                  SizedBox(height: 20),

                  Text("Change Password"),
                  TextField(
                    controller: passwordController,
                    obscureText: true,
                  ),
                  ElevatedButton(
                      onPressed: updatePassword,
                      child: Text("Update Password")),
                  SizedBox(height: 20),

                  Text("Date of Birth"),
                  TextField(controller: dobController),
                  ElevatedButton(
                      onPressed: updateDOB, child: Text("Update DOB")),
                  SizedBox(height: 40),

                  ElevatedButton(
                    onPressed: logout,
                    style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
                    child: Text("Logout"),
                  ),
                ],
              ),
            ),
    );
  }
}