import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class StudentsPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final CollectionReference studentsRef = FirebaseFirestore.instance
        .collection('students');

    return Scaffold(
      appBar: AppBar(title: Text("Students List")),
      body: StreamBuilder(
        stream: studentsRef.snapshots(),
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return Center(child: Text("Error occurred"));
          }

          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          }

          final data = snapshot.data!.docs;

          return ListView.builder(
            itemCount: data.length,
            itemBuilder: (context, index) {
              final student = data[index];

              return ListTile(
                title: Text(student['name']),
                subtitle: Text(
                  "Roll: ${student['rollNumber']} | Course: ${student['course']}",
                ),
              );
            },
          );
        },
      ),
    );
  }
}
