import 'package:cloud_firestore/cloud_firestore.dart';

class UserService {
  final CollectionReference users = FirebaseFirestore.instance.collection(
    'users',
  );

  Future addUser(String name, String age) async {
    await users.add({"name": name, "age": age});
  }

  Stream<QuerySnapshot> getUsers() {
    return users.snapshots();
  }

  Future updateUser(String id, String name, String age) async {
    await users.doc(id).update({"name": name, "age": age});
  }

  Future deleteUser(String id) async {
    await users.doc(id).delete();
  }
}
