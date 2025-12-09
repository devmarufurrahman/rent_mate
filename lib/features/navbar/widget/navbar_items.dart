import 'package:flutter/material.dart';

import '../../../core/utils/constants/colors.dart';

class NavbarItems extends StatelessWidget {
  final String iconPath;
  final bool selected;
  final VoidCallback onTap;

  const NavbarItems({
    super.key,
    required this.iconPath,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: selected ? AppColors.surfaceLight : Colors.transparent,
          shape: BoxShape.circle,
        ),
        child: Image.asset(
          iconPath,
          width: 26,
          height: 26,
          color: selected ? AppColors.secondary : Colors.black,
        ),
      ),
    );
  }
}
