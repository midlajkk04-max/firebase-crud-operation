import 'package:blood_donation_app/service/service.dart';
import 'package:flutter/material.dart';


class AddUserScreen extends StatelessWidget {

  final nameController = TextEditingController();
  final ageController = TextEditingController();

  final UserService userService = UserService();

  @override
  Widget build(BuildContext context) {
    
    return Scaffold(
      appBar: AppBar(
        title: Text("Add User"),
      ),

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
              decoration: InputDecoration(
              
                labelText: "Age"),
            ),

            SizedBox(height: 20),

            ElevatedButton(
              onPressed: () {

                userService.addUser(
                  nameController.text,
                  ageController.text,
                );

                Navigator.pop(context);
              },
              child: Text("Add User"),
            )

          ],
        ),
      ),
    );
  }
}