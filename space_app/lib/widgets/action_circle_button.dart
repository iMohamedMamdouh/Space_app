import 'package:flutter/material.dart';
import 'package:space_app/core/utils/app_colors.dart';

class ActionCircleButton extends StatelessWidget {
  const ActionCircleButton({super.key, required this.icon, this.onPressed});

  final IconData icon;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 48,
      height: 48,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          elevation: 0,
          shape: const CircleBorder(),
          padding: EdgeInsets.zero,
          foregroundColor: AppColors.white,
          backgroundColor: AppColors.red,
        ),
        child: Icon(icon, size: 22),
      ),
    );
  }
}
