import 'package:flutter/material.dart';
import 'package:space_app/core/utils/app_colors.dart';
import 'package:space_app/core/utils/app_text_style.dart';
import 'package:space_app/widgets/action_circle_button.dart';

class PlanetAppBar extends StatelessWidget {
  const PlanetAppBar({
    super.key,
    required this.topTitle,
    required this.bottomTitle,
    this.showBackButton = false,
    this.onBack,
  });

  final String topTitle;
  final String bottomTitle;
  final bool showBackButton;
  final VoidCallback? onBack;

  @override
  Widget build(BuildContext context) {
    final topPadding = MediaQuery.of(context).padding.top;

    return ClipRRect(
      borderRadius: const BorderRadius.vertical(bottom: Radius.circular(24)),
      child: SizedBox(
        height: 200 + topPadding,
        child: Stack(
          fit: StackFit.expand,
          children: [
            Image.asset('assets/images/top_image.png', fit: BoxFit.cover),
            DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    AppColors.black.withValues(alpha: 0.35),
                    AppColors.black.withValues(alpha: 0.85),
                  ],
                ),
              ),
            ),

            // Layer 3: top-center title.
            Padding(
              padding: EdgeInsets.only(top: topPadding + 16),
              child: Align(
                alignment: Alignment.topCenter,
                child: Text(topTitle, style: AppTextStyle.title),
              ),
            ),

            // Layer 4: bottom-left title.
            Padding(
              padding: const EdgeInsets.all(16),
              child: Align(
                alignment: Alignment.bottomLeft,
                child: Text(bottomTitle, style: AppTextStyle.subtitle),
              ),
            ),

            // Layer 5: optional back button.
            if (showBackButton)
              Padding(
                padding: EdgeInsets.only(top: topPadding + 12, left: 12),
                child: Align(
                  alignment: Alignment.topLeft,
                  child: ActionCircleButton(
                    icon: Icons.arrow_back,
                    onPressed: onBack ?? () => Navigator.of(context).pop(),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
