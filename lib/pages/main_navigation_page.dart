import 'package:flutter/material.dart';

import '../theme/app_colors.dart';

import 'insight_page.dart';
import 'profile_page.dart';
import 'practice_page.dart';
import 'library_page.dart';
import '../widgets/nav_item.dart';

class MainNavigationPage extends StatefulWidget {
  const MainNavigationPage({super.key});

  @override
  State<MainNavigationPage> createState() =>
      _MainNavigationPageState();
}

class _MainNavigationPageState
    extends State<MainNavigationPage> {

  int selectedIndex = 0;

  final List<Widget> pages = [

    const LibraryPage(),

    const PracticePage(),

    const InsightPage(),

    const ProfilePage(),
  ];

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      body: pages[selectedIndex],

      bottomNavigationBar: Container(

        height: 100,

        decoration: BoxDecoration(

          color: Colors.white,

          borderRadius:
          const BorderRadius.vertical(
            top: Radius.circular(28),
          ),

          boxShadow: [

            BoxShadow(

              color:
              AppColors.primary
                  .withOpacity(0.05),

              blurRadius: 20,

              offset:
              const Offset(0, -4),
            ),
          ],
        ),

        child: Row(

          mainAxisAlignment:
          MainAxisAlignment.spaceAround,

          children: [

            NavItem(

              icon:
              Icons.menu_book_outlined,

              label: "Library",

              isSelected:
              selectedIndex == 0,

              onTap: () {

                setState(() {

                  selectedIndex = 0;
                });
              },
            ),

            NavItem(

              icon:
              Icons.quiz_outlined,

              label: "Practice",

              isSelected:
              selectedIndex == 1,

              onTap: () {

                setState(() {

                  selectedIndex = 1;
                });
              },
            ),



            NavItem(

              icon:
              Icons.insights_outlined,

              label: "Insights",

              isSelected:
              selectedIndex == 2,

              onTap: () {

                setState(() {

                  selectedIndex = 2;
                });
              },
            ),

            NavItem(

              icon:
              Icons.person_outline,

              label: "Profile",

              isSelected:
              selectedIndex == 3,

              onTap: () {

                setState(() {

                  selectedIndex = 3;
                });
              },
            ),
          ],
        ),
      ),
    );
  }
}