import 'package:flutter/material.dart';
import 'package:islami/core/app_styles.dart';
import 'package:islami/model/hadeth.dart';

class HadethDetailsScreen extends StatelessWidget {
  const HadethDetailsScreen({super.key, required this.hadith});

  final HadithEntry hadith;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(hadith.title, textDirection: TextDirection.rtl),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(22),
        child: Directionality(
          textDirection: TextDirection.rtl,
          child: Text(
            hadith.text,
            textAlign: TextAlign.justify,
            style: AppTextStyles.body,
          ),
        ),
      ),
    );
  }
}
