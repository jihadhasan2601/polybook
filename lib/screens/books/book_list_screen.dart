import 'package:flutter/material.dart';
import '../../models/book_model.dart';
import '../../services/firestore_service.dart';
import 'book_details_screen.dart';

class BookListScreen extends StatelessWidget {
  final String departmentId;
  final String semesterId;
  final String semesterName;

  const BookListScreen({
    super.key,
    required this.departmentId,
    required this.semesterId,
    required this.semesterName,
  });

  @override
  Widget build(BuildContext context) {
    final firestore = FirestoreService();

    return Scaffold(
      backgroundColor: const Color(0xff121212),

      appBar: AppBar(
        backgroundColor: const Color(0xff121212),
        elevation: 0,
        centerTitle: true,
        title: Text(
          semesterName,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
      ),

      body: Column(
        children: [

          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              style: const TextStyle(color: Colors.white),
              decoration: InputDecoration(
                hintText: "Search Book...",
                hintStyle: const TextStyle(color: Colors.white54),

                prefixIcon:
                const Icon(Icons.search, color: Colors.amber),

                filled: true,
                fillColor: const Color(0xff1F1F1F),

                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),

          Expanded(
            child: StreamBuilder<List<BookModel>>(
              stream: firestore.getSemesterBooks(
                department: departmentId,
                semester: semesterId,
              ),
              builder: (context, snapshot) {

                if (snapshot.connectionState ==
                    ConnectionState.waiting) {
                  return const Center(
                    child: CircularProgressIndicator(
                      color: Colors.amber,
                    ),
                  );
                }

                if (!snapshot.hasData ||
                    snapshot.data!.isEmpty) {
                  return const Center(
                    child: Text(
                      "No Books Found",
                      style: TextStyle(color: Colors.white),
                    ),
                  );
                }

                final books = snapshot.data!;

                return ListView.builder(
                  padding:
                  const EdgeInsets.symmetric(horizontal: 16),
                  itemCount: books.length,
                  itemBuilder: (context, index) {

                    final book = books[index];

                    return Container(
                      margin:
                      const EdgeInsets.only(bottom: 18),

                      decoration: BoxDecoration(
                        color: const Color(0xff1F1F1F),

                        borderRadius:
                        BorderRadius.circular(18),

                        border: Border.all(
                          color: Colors.amber.withOpacity(.25),
                        ),
                      ),

                      child: InkWell(
                        borderRadius:
                        BorderRadius.circular(18),

                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => BookDetailsScreen(
                                book: book,
                              ),
                            ),
                          );
                        },

                        child: Padding(
                          padding:
                          const EdgeInsets.all(15),

                          child: Row(
                            children: [

                              Container(
                                width: 70,
                                height: 95,

                                decoration: BoxDecoration(
                                  color: Colors.grey.shade800,
                                  borderRadius:
                                  BorderRadius.circular(
                                      12),
                                ),

                                child: book.coverUrl.isEmpty
                                    ? const Icon(
                                  Icons.menu_book,
                                  color:
                                  Colors.amber,
                                  size: 35,
                                )
                                    : ClipRRect(
                                  borderRadius:
                                  BorderRadius
                                      .circular(12),
                                  child:
                                  Image.network(
                                    book.coverUrl,
                                    fit: BoxFit.cover,
                                  ),
                                ),
                              ),

                              const SizedBox(width: 15),

                              Expanded(
                                child: Column(
                                  crossAxisAlignment:
                                  CrossAxisAlignment
                                      .start,

                                  children: [

                                    Text(
                                      book.title,
                                      maxLines: 2,
                                      overflow:
                                      TextOverflow
                                          .ellipsis,
                                      style:
                                      const TextStyle(
                                        color:
                                        Colors.white,
                                        fontSize: 17,
                                        fontWeight:
                                        FontWeight.bold,
                                      ),
                                    ),

                                    const SizedBox(height: 8),

                                    Text(
                                      "Publisher : ${book.publisher}",
                                      style:
                                      const TextStyle(
                                        color: Colors
                                            .white70,
                                      ),
                                    ),

                                    const SizedBox(height: 5),

                                    Text(
                                      "Code : ${book.code}",
                                      style:
                                      const TextStyle(
                                        color:
                                        Colors.amber,
                                        fontWeight:
                                        FontWeight.w600,
                                      ),
                                    ),

                                    const SizedBox(height: 12),

                                    Row(
                                      children: [

                                        ElevatedButton.icon(
                                          style:
                                          ElevatedButton
                                              .styleFrom(
                                            backgroundColor:
                                            Colors
                                                .amber,
                                            foregroundColor:
                                            Colors
                                                .black,
                                          ),

                                          onPressed: () {},

                                          icon:
                                          const Icon(
                                            Icons
                                                .picture_as_pdf,
                                          ),

                                          label:
                                          const Text(
                                              "Read"),
                                        ),

                                        const SizedBox(
                                            width: 10),

                                        IconButton(
                                          onPressed: () {},

                                          icon: const Icon(
                                            Icons.favorite_border,
                                            color:
                                            Colors.red,
                                          ),
                                        ),

                                        IconButton(
                                          onPressed: () {},

                                          icon: const Icon(
                                            Icons.download,
                                            color: Colors
                                                .white,
                                          ),
                                        ),
                                      ],
                                    )
                                  ],
                                ),
                              )
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}