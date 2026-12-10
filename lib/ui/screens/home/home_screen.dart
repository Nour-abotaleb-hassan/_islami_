import 'package:flutter/material.dart';
import 'package:islami/core/app_assets.dart';
import 'package:islami/core/app_colors.dart';
import 'package:islami/core/app_strings.dart';
import 'package:islami/ui/screens/home/tabs/hadeth/hadeth_tab.dart';
import 'package:islami/ui/screens/home/widgets/brand_header.dart';
import 'package:islami/ui/screens/home/tabs/quran/quran_tab.dart';
import 'package:islami/ui/screens/home/tabs/radio/radio_tab.dart';
import 'package:islami/ui/screens/home/tabs/sebha/sebha_tab.dart';
import 'package:islami/ui/screens/home/tabs/time/time_tab.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedTab = 0;

  static const List<Widget> _pages = [
    QuranTab(),
    HadethTab(),
    SebhaTab(),
    RadioTab(),
    TimeTab(),
  ];

  static const List<BottomNavigationBarItem> _navigationItems = [
    BottomNavigationBarItem(
      icon: Icon(Icons.menu_book_rounded),
      label: AppStrings.quranTab,
    ),
    BottomNavigationBarItem(
      icon: Icon(Icons.auto_stories_rounded),
      label: AppStrings.hadithTab,
    ),
    BottomNavigationBarItem(
      icon: Icon(Icons.radio_button_checked_rounded),
      label: AppStrings.sebhaTab,
    ),
    BottomNavigationBarItem(
      icon: Icon(Icons.radio_rounded),
      label: AppStrings.radioTab,
    ),
    BottomNavigationBarItem(
      icon: Icon(Icons.access_time_filled_rounded),
      label: AppStrings.timeTab,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset(
              AppAssets.homeBackgrounds[_selectedTab],
              fit: BoxFit.cover,
            ),
          ),
          const Positioned.fill(child: ColoredBox(color: AppColors.imageScrim)),
          SafeArea(
            child: Column(
              children: [
                const BrandHeader(),
                Expanded(
                  child: IndexedStack(index: _selectedTab, children: _pages),
                ),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedTab,
        items: _navigationItems,
        onTap: (value) => setState(() => _selectedTab = value),
        selectedFontSize: 12,
        unselectedFontSize: 11,
        selectedIconTheme: const IconThemeData(size: 23),
        unselectedIconTheme: const IconThemeData(size: 21),
        type: BottomNavigationBarType.fixed,
        backgroundColor: AppColors.gold,
      ),
    );
  }
}
