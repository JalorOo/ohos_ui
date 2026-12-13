double getIconScaleSize(String iconName, double size) {
  const Map<String, double> scaleMap = {
    'chevron_left': 1.33,
  };
  return size * (scaleMap[iconName] ?? 1.0);
}