import 'package:book_quest/pages/favourite_page.dart';
import 'package:book_quest/pages/home_page.dart';
import 'package:book_quest/pages/profile_page.dart';
import 'package:book_quest/pages/search_page.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

import '../models/MyDrawer.dart';

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

class _MainPageState extends State<MainPage> {
  final Controller controller =
      Get.put(Controller()); // Initialize your GetX controller

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey, // Assign the GlobalKey to Scaffold
      drawer: MyDrawer(),
      bottomNavigationBar: Obx(
        () => NavigationBar(
          height: 60, // Adjust the height as needed
          elevation: 0,
          // Remove background color customization to use default
          backgroundColor: Theme.of(context).colorScheme.primary,
          selectedIndex: controller.selectedIndex.value,
          onDestinationSelected: (index) =>
              controller.selectedIndex.value = index,
          destinations: [
            Padding(
              padding: const EdgeInsets.only(top: 15.0),
              child: NavigationDestination(
                icon: Icon(Iconsax.home,
                    color: Theme.of(context)
                        .colorScheme
                        .tertiary
                        .withOpacity(0.4)),
                selectedIcon: Icon(
                  Iconsax.home,
                  color: Theme.of(context).colorScheme.inversePrimary,
                ),
                label: '',
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(top: 15.0),
              child: NavigationDestination(
                icon: Icon(Iconsax.search_normal_1,
                    color: Theme.of(context)
                        .colorScheme
                        .tertiary
                        .withOpacity(0.4)),
                selectedIcon: Icon(
                  Iconsax.search_normal_1,
                  color: Theme.of(context).colorScheme.inversePrimary,
                ),
                label: '',
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(top: 15.0),
              child: NavigationDestination(
                icon: Icon(Iconsax.heart,
                    color: Theme.of(context)
                        .colorScheme
                        .tertiary
                        .withOpacity(0.4)),
                selectedIcon: Icon(
                  Iconsax.heart,
                  color: Theme.of(context).colorScheme.inversePrimary,
                ),
                label: '',
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(top: 15.0),
              child: NavigationDestination(
                icon: Icon(Iconsax.profile_circle,
                    color: Theme.of(context)
                        .colorScheme
                        .tertiary
                        .withOpacity(0.4)),
                selectedIcon: Icon(
                  Iconsax.profile_circle,
                  color: Theme.of(context).colorScheme.inversePrimary,
                ),
                label: '',
              ),
            ),
          ],
        ),
      ),
      body: Obx(
        () => controller.screens[controller.selectedIndex.value],
      ),
    );
  }
}

class Controller extends GetxController {
  var selectedIndex = 0.obs; // Reactive variable for selected index
  final screens = <Widget>[
    HomePage(scaffoldKey: _scaffoldKey),
    SearchPage(),
    FavouritePage(),
    ProfilePage(),
  ];
}
