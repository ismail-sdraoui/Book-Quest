import 'package:book_quest/pages/authors_page.dart';
import 'package:book_quest/pages/profile_page.dart';
import 'package:book_quest/pages/settings_page.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:iconsax/iconsax.dart';

class MyDrawer extends StatelessWidget {
  const MyDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: Theme.of(context).colorScheme.primary,
      child: Column(
        children: [
          // Top section with Expanded
          Expanded(
            child: Column(
              children: [
                // Logo
                DrawerHeader(
                  child: Icon(
                    Iconsax.book_1,
                    color: Theme.of(context).colorScheme.inversePrimary,
                    size: 40,
                  ),
                ),

                // Home
                Padding(
                  padding: const EdgeInsets.only(left: 20.0),
                  child: ListTile(
                    title: Text(
                      "Home",
                      style:
                          GoogleFonts.dosis(textStyle: TextStyle(fontSize: 20)),
                    ),
                    leading: const Icon(Iconsax.home),
                    onTap: () {
                      Navigator.pop(context);
                    },
                  ),
                ),

                // AI Questions
                Padding(
                  padding: const EdgeInsets.only(left: 20.0),
                  child: ListTile(
                    title: Text(
                      "Categories",
                      style:
                          GoogleFonts.dosis(textStyle: TextStyle(fontSize: 20)),
                    ),
                    leading: const Icon(Iconsax.category),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const ProfilePage(),
                        ),
                      );
                    },
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 20.0),
                  child: ListTile(
                    title: Text(
                      "Authors",
                      style:
                          GoogleFonts.dosis(textStyle: TextStyle(fontSize: 20)),
                    ),
                    leading: const Icon(Iconsax.user),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => AuthorPage(),
                        ),
                      );
                    },
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 20.0),
                  child: ListTile(
                    title: Text(
                      "My Library",
                      style:
                          GoogleFonts.dosis(textStyle: TextStyle(fontSize: 20)),
                    ),
                    leading: const Icon(Iconsax.archive_book),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const ProfilePage(),
                        ),
                      );
                    },
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 20.0),
                  child: ListTile(
                    title: Text(
                      "Downloads",
                      style:
                          GoogleFonts.dosis(textStyle: TextStyle(fontSize: 20)),
                    ),
                    leading: const Icon(Iconsax.document_download),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const ProfilePage(),
                        ),
                      );
                    },
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 20.0),
                  child: ListTile(
                    title: Text(
                      "Last Reads",
                      style:
                          GoogleFonts.dosis(textStyle: TextStyle(fontSize: 20)),
                    ),
                    leading: const Icon(Iconsax.clock),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const ProfilePage(),
                        ),
                      );
                    },
                  ),
                ),

                // Settings
                Padding(
                  padding: const EdgeInsets.only(left: 20.0),
                  child: ListTile(
                    title: Text(
                      "Settings",
                      style:
                          GoogleFonts.dosis(textStyle: TextStyle(fontSize: 20)),
                    ),
                    leading: const Icon(Iconsax.setting),
                    onTap: () {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => SettingsPage(),
                          ));
                    },
                  ),
                ),
              ],
            ),
          ),

          // Bottom section with logout
          Padding(
            padding: const EdgeInsets.only(left: 20.0, bottom: 25.0),
            child: ListTile(
              title: Text(
                "Log Out",
                style: GoogleFonts.dosis(textStyle: TextStyle(fontSize: 20)),
              ),
              leading: const Icon(Iconsax.logout),
              onTap: () {},
            ),
          ),
        ],
      ),
    );
  }
}
