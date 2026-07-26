import 'package:flutter/material.dart';
import '../../models/book_model.dart';

class BookDetailsScreen extends StatelessWidget {
  final BookModel book;

  const BookDetailsScreen({
    super.key,
    required this.book,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xff121212),

      appBar: AppBar(
        backgroundColor: const Color(0xff121212),
        elevation: 0,
        title: const Text("Book Details"),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Column(
          children: [

            // Book Cover
            Container(
              height: 260,
              width: 180,

              decoration: BoxDecoration(
                color: Colors.grey.shade800,
                borderRadius: BorderRadius.circular(18),
              ),

              child: book.coverUrl.isEmpty
                  ? const Icon(
                Icons.menu_book,
                size: 80,
                color: Colors.amber,
              )
                  : ClipRRect(
                borderRadius:
                BorderRadius.circular(18),
                child: Image.network(
                  book.coverUrl,
                  fit: BoxFit.cover,
                ),
              ),
            ),

            const SizedBox(height: 25),

            Text(
              book.title,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 12),

            Text(
              "Code : ${book.code}",
              style: const TextStyle(
                color: Colors.amber,
                fontSize: 16,
              ),
            ),

            const SizedBox(height: 6),

            Text(
              "Publisher : ${book.publisher}",
              style: const TextStyle(
                color: Colors.white70,
              ),
            ),

            const SizedBox(height: 20),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: const [
                Icon(Icons.star,color: Colors.amber),
                Icon(Icons.star,color: Colors.amber),
                Icon(Icons.star,color: Colors.amber),
                Icon(Icons.star,color: Colors.amber),
                Icon(Icons.star_half,color: Colors.amber),

                SizedBox(width:8),

                Text(
                  "4.8",
                  style: TextStyle(color: Colors.white),
                )
              ],
            ),

            const SizedBox(height: 30),

            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "Description",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            const SizedBox(height: 10),

            Text(
              book.description,
              style: const TextStyle(
                color: Colors.white70,
                height: 1.6,
              ),
            ),

            const SizedBox(height: 35),

            Row(
              children: [

                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () {},
                    icon: const Icon(Icons.picture_as_pdf),
                    label: const Text("Read PDF"),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.amber,
                      foregroundColor: Colors.black,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                    ),
                  ),
                ),

                const SizedBox(width:10),

                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () {},
                    icon: const Icon(Icons.download),
                    label: const Text("Download"),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue,
                    ),
                  ),
                ),

              ],
            ),

            const SizedBox(height:20),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [

                IconButton(
                  onPressed: () {},
                  icon: const Icon(
                    Icons.favorite_border,
                    color: Colors.red,
                    size: 30,
                  ),
                ),

                IconButton(
                  onPressed: () {},
                  icon: const Icon(
                    Icons.share,
                    color: Colors.white,
                    size: 30,
                  ),
                ),

                IconButton(
                  onPressed: () {},
                  icon: const Icon(
                    Icons.bookmark_border,
                    color: Colors.amber,
                    size: 30,
                  ),
                ),

              ],
            ),

          ],
        ),
      ),
    );
  }
}