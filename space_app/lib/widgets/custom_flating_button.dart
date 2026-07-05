import 'package:flutter/material.dart';
import 'package:space_app/core/utils/app_colors.dart';
import 'package:space_app/core/utils/app_text_style.dart';

class CustomFlatingButton extends StatelessWidget {
  const CustomFlatingButton({super.key, required this.title, this.onPressed});

  final String title;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        elevation: 0,
        foregroundColor: AppColors.white,
        backgroundColor: AppColors.red,
        padding: const EdgeInsets.all(16),
      ),
      child: Row(
        children: [
          Text(title, style: AppTextStyle.button),
          const Spacer(),
          const Icon(Icons.arrow_forward, size: 22),
        ],
      ),
    );
  }
}
