import 'package:flutter/material.dart';
import 'package:space_app/core/utils/app_colors.dart';
import 'package:space_app/core/utils/app_text_style.dart';
import 'package:space_app/data/planet_data.dart';
import 'package:space_app/models/planet_model.dart';
import 'package:space_app/screens/planet_details_screen.dart';
import 'package:space_app/widgets/action_circle_button.dart';
import 'package:space_app/widgets/custom_flating_button.dart';
import 'package:space_app/widgets/planet_3d_viewer.dart';
import 'package:space_app/widgets/planet_app_bar.dart';

class ExploreScreen extends StatefulWidget {
  const ExploreScreen({super.key});

  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {
  static const int _initialPage = 3;

  late final PageController _pageController = PageController(
    initialPage: _initialPage,
  );
  int _currentIndex = _initialPage;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _goTo(int index) {
    if (index < 0 || index >= planetsData.length) return;
    _pageController.animateToPage(
      index,
      duration: const Duration(milliseconds: 400),
      curve: Curves.easeInOut,
    );
  }

  void _openDetails(Planet planet) {
    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => PlanetDetailsScreen(planet: planet)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final planet = planetsData[_currentIndex];

    return Scaffold(
      backgroundColor: AppColors.black,
      body: Column(
        children: [
          const PlanetAppBar(
            topTitle: 'Explore',
            bottomTitle: 'Which planet\nwould you like to explore?',
          ),
          Expanded(
            child: PageView.builder(
              controller: _pageController,
              itemCount: planetsData.length,
              onPageChanged: (index) => setState(() => _currentIndex = index),
              itemBuilder: (context, index) {
                if (index != _currentIndex) {
                  return const SizedBox.shrink();
                }
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Planet3DViewer(src: planetsData[index].model3DPath),
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                ActionCircleButton(
                  icon: Icons.arrow_back,
                  onPressed: () => _goTo(_currentIndex - 1),
                ),
                Expanded(
                  child: Text(
                    planet.planetName,
                    textAlign: TextAlign.center,
                    style: AppTextStyle.title,
                  ),
                ),
                ActionCircleButton(
                  icon: Icons.arrow_forward,
                  onPressed: () => _goTo(_currentIndex + 1),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 24, 16, 24),
            child: CustomFlatingButton(
              title: 'Explore ${planet.planetName}',
              onPressed: () => _openDetails(planet),
            ),
          ),
        ],
      ),
    );
  }
}
