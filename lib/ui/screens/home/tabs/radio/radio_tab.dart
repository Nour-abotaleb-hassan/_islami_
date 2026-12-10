import 'package:flutter/material.dart';
import 'package:islami/core/app_colors.dart';
import 'package:islami/core/app_strings.dart';
import 'package:islami/ui/screens/home/tabs/radio/widget/radio_program_list.dart';

class RadioTab extends StatelessWidget {
  const RadioTab({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Column(
        children: [
          const TabBar(
            labelColor: AppColors.gold,
            unselectedLabelColor: AppColors.textMuted,
            indicatorColor: AppColors.gold,
            tabs: [
              Tab(text: AppStrings.radioTitle),
              Tab(text: AppStrings.recitersTitle),
            ],
          ),
          Expanded(
            child: TabBarView(
              children: [
                RadioProgramList(
                  names: AppStrings.radioStationNames,
                  subtitle: AppStrings.listenToQuran,
                  icon: Icons.radio_rounded,
                ),
                RadioProgramList(
                  names: AppStrings.reciterNames,
                  subtitle: AppStrings.liveRecitation,
                  icon: Icons.person_rounded,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
