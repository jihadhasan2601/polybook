import 'package:flutter/material.dart';
import '../../models/book_model.dart';
import '../../services/firestore_service.dart';

class SemesterBooksScreen extends StatelessWidget {
  const SemesterBooksScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final firestoreService = FirestoreService();

    return Scaffold(
      appBar: AppBar(
        title: const Text("Semester 1 Books"),
      ),
      body: StreamBuilder<List<BookModel>>(
        stream: firestoreService.getSemesterBooks(
          department: "cst",
          semester: "sem1",
        ),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(
              child: Text("No Books Found"),
            );
          }

          final books = snapshot.data!;

          return ListView.builder(
            itemCount: books.length,
            itemBuilder: (context, index) {
              final book = books[index];

              return Card(
                margin: const EdgeInsets.all(10),
                child: ListTile(
                  title: Text(book.title),
                  subtitle: Text(book.publisher),
                  trailing: Text(book.code),
                ),
              );
            },
          );
        },
      ),
    );
  }
}