import 'package:flutter/material.dart';
import 'package:space_app/core/utils/app_colors.dart';
import 'package:space_app/core/utils/app_text_style.dart';
import 'package:space_app/models/planet_model.dart';
import 'package:space_app/widgets/planet_3d_viewer.dart';
import 'package:space_app/widgets/planet_app_bar.dart';

class PlanetDetailsScreen extends StatelessWidget {
  const PlanetDetailsScreen({super.key, required this.planet});

  final Planet planet;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.black,
      body: Column(
        children: [
          PlanetAppBar(
            topTitle: planet.planetName,
            bottomTitle: planet.title,
            showBackButton: true,
          ),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    height: 320,
                    child: Planet3DViewer(src: planet.model3DPath),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('About', style: AppTextStyle.title),
                        const SizedBox(height: 8),
                        Text(planet.about, style: AppTextStyle.body),
                        const SizedBox(height: 24),
                        _InfoRow(
                          label: 'Distance from Sun (km)',
                          value: '${planet.distanceFromSunKm}',
                        ),
                        _InfoRow(
                          label: 'Length of Day (hours)',
                          value: '${planet.lengthOfDayHours}',
                        ),
                        _InfoRow(
                          label: 'Orbital Period (Earth years)',
                          value: '${planet.orbitalPeriodEarthYears}',
                        ),
                        _InfoRow(
                          label: 'Radius (km)',
                          value: '${planet.radiusKm}',
                        ),
                        _InfoRow(label: 'Mass (kg)', value: planet.massKg),
                        _InfoRow(
                          label: 'Gravity (m/s²)',
                          value: '${planet.gravity}',
                        ),
                        _InfoRow(
                          label: 'Surface Area (km²)',
                          value: planet.surfaceAreaKm2,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Text.rich(
        TextSpan(
          children: [
            TextSpan(
              text: label,
              style: AppTextStyle.subtitle.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            TextSpan(text: ' : $value', style: AppTextStyle.subtitle),
          ],
        ),
      ),
    );
  }
}
