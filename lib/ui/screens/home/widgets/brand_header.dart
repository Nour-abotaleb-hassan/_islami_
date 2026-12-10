import 'package:flutter/material.dart';
import 'package:islami/core/app_assets.dart';

class BrandHeader extends StatelessWidget {
  const BrandHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 8, 24, 4),
      child: Center(
        child: Image.asset(
          AppAssets.brandLogo,
          width: 250,
          height: 106,
          fit: BoxFit.contain,
        ),
      ),
    );
  }
}
