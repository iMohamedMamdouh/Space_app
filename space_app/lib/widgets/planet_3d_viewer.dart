import 'package:flutter/material.dart';
import 'package:flutter_3d_controller/flutter_3d_controller.dart';
import 'package:space_app/core/utils/app_colors.dart';

/// Renders a planet's interactive 3D model (`.glb`) using
/// `flutter_3d_controller`.
class Planet3DViewer extends StatelessWidget {
  const Planet3DViewer({super.key, required this.src});

  final String src;

  @override
  Widget build(BuildContext context) {
    return Flutter3DViewer(
      src: src,
      progressBarColor: AppColors.red,
    );
  }
}
