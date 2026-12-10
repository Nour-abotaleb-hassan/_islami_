import 'package:flutter/material.dart';
import 'package:islami/core/app_colors.dart';
import 'package:islami/core/app_strings.dart';
import 'package:islami/model/sura_model.dart';

class SuraPickerSheet extends StatelessWidget {
  const SuraPickerSheet({super.key, required this.suras});

  final List<SuraInfo> suras;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(20),
            child: Text(
              AppStrings.addSura,
              style: const TextStyle(color: AppColors.gold, fontSize: 20),
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: suras.length,
              itemBuilder: (context, index) {
                final sura = suras[index];
                return ListTile(
                  title: Text(sura.name, textDirection: TextDirection.rtl),
                  subtitle: Text('${AppStrings.suraLabel} ${sura.number}'),
                  onTap: () => Navigator.of(context).pop(sura),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
