import 'package:flutter/material.dart';
import 'package:islami/ui/screens/home/tabs/radio/widget/radio_program_card.dart';

class RadioProgramList extends StatelessWidget {
  const RadioProgramList({
    super.key,
    required this.names,
    required this.subtitle,
    required this.icon,
  });

  final List<String> names;
  final String subtitle;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: const EdgeInsets.fromLTRB(18, 14, 18, 18),
      itemCount: names.length,
      separatorBuilder: (_, __) => const SizedBox(height: 10),
      itemBuilder: (context, index) =>
          RadioProgramCard(title: names[index], subtitle: subtitle, icon: icon),
    );
  }
}
