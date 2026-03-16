import 'package:blood_donation_app/service/service.dart';
import 'package:flutter/material.dart';

class EditUserScreen extends StatelessWidget {
  final String id;
  final String name;
  final String age;

  EditUserScreen({required this.id, required this.name, required this.age});

  final UserService userService = UserService();

  @override
  Widget build(BuildContext context) {
    final nameController = TextEditingController(text: name);
    final ageController = TextEditingController(text: age);

    return Scaffold(
      appBar: AppBar(title: Text("Edit User")),

      body: Padding(
        padding: EdgeInsets.all(20),

        child: Column(
          children: [
            TextField(
              controller: nameController,
              decoration: InputDecoration(labelText: "Name"),
            ),

            TextField(
              controller: ageController,
              decoration: InputDecoration(labelText: "Age"),
            ),

            SizedBox(height: 20),

            ElevatedButton(
              onPressed: () {
                userService.updateUser(
                  id,
                  nameController.text,
                  ageController.text,
                );

                Navigator.pop(context);
              },
              child: Text("Update User"),
            ),
          ],
        ),
      ),
    );
  }
}
