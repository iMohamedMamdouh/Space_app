class Planet {
  final String planetName;
  final String pngImage;
  final String model3D;
  final String title;
  final String about;
  final num distanceFromSunKm;
  final num lengthOfDayHours;
  final num orbitalPeriodEarthYears;
  final num radiusKm;
  final String massKg;
  final num gravity;
  final String surfaceAreaKm2;

  const Planet({
    required this.planetName,
    required this.pngImage,
    required this.model3D,
    required this.title,
    required this.about,
    required this.distanceFromSunKm,
    required this.lengthOfDayHours,
    required this.orbitalPeriodEarthYears,
    required this.radiusKm,
    required this.massKg,
    required this.gravity,
    required this.surfaceAreaKm2,
  });

  /// Full asset path for the planet's 3D model (`.glb`).
  String get model3DPath => 'assets/models/$model3D';
}
