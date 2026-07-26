import 'package:flutter/material.dart';
import 'package:polybook/core/theme/app_colors.dart';
import 'package:polybook/widgets/custom_search_bar.dart';
import 'package:polybook/widgets/welcome_card.dart';
import 'package:polybook/widgets/category_card.dart';
import 'package:polybook/screens/books/books_screen.dart';
import 'package:polybook/screens/notes/notes_screen.dart';
import 'package:polybook/screens/lab_manual/lab_manual_screen.dart';
import 'package:polybook/screens/syllabus/syllabus_screen.dart';
import 'package:polybook/screens/notice/notice_screen.dart';
import 'package:polybook/screens/favorite/favorite_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,

      appBar: AppBar(
        title: const Text(
          'PolyBook',
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.notifications_none_rounded),
          ),
        ],
      ),

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Search Bar
              const CustomSearchBar(),

              const SizedBox(height: 20),

              // Welcome Card
              const WelcomeCard(),

              const SizedBox(height: 25),

              // Category Title
              const Text(
                "Categories",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 15),

              // Category Grid
              Expanded(
                child: GridView.count(
                  crossAxisCount: 2,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                  childAspectRatio: 1.5,
                  children: [
                    CategoryCard(
                      title: 'Books',
                      subtitle: '1200+ Books',
                      icon: Icons.menu_book,
                      iconBackground: Colors.blue,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const BooksScreen(),
                          ),
                        );
                      },
                    ),

                    CategoryCard(
                      title: 'Notes',
                      subtitle: '850+ Notes',
                      icon: Icons.note_alt,
                      iconBackground: Colors.purple,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const NotesScreen(),
                          ),
                        );
                      },
                    ),

                    CategoryCard(
                      title: 'Lab Manual',
                      subtitle: '300+ Manual',
                      icon: Icons.science,
                      iconBackground: Colors.teal,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const LabManualScreen(),
                          ),
                        );
                      },
                    ),

                    CategoryCard(
                      title: 'Syllabus',
                      subtitle: 'All Semesters',
                      icon: Icons.description,
                      iconBackground: Colors.orange,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const SyllabusScreen(),
                          ),
                        );
                      },
                    ),

                    CategoryCard(
                      title: 'Notice',
                      subtitle: 'Latest Updates',
                      icon: Icons.campaign,
                      iconBackground: Colors.pink,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const NoticeScreen(),
                          ),
                        );
                      },
                    ),

                    CategoryCard(
                      title: 'Favorite',
                      subtitle: 'Your Collection',
                      icon: Icons.favorite,
                      iconBackground: Colors.red,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const FavoriteScreen(),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}