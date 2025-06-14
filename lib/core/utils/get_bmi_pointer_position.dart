double getBMIPointerPosition(double bmi) {
  if (bmi <= 18.5) {
    // Yellow Zone (0.0 - 0.25)
    return (bmi / 18.5) * 0.25;
  } else if (bmi <= 24.9) {
    // Green Zone (0.25 - 0.5)
    return 0.25 + ((bmi - 18.5) / (24.9 - 18.5)) * 0.25;
  } else if (bmi <= 29.9) {
    // Light Red Zone (0.5 - 0.75)
    return 0.5 + ((bmi - 24.9) / (29.9 - 24.9)) * 0.25;
  } else {
    // Dark Red Zone (0.75 - 1.0)
    // Cap the BMI to a reasonable maximum like 40
    final cappedBMI = bmi.clamp(30.0, 40.0);
    return 0.75 + ((cappedBMI - 30.0) / (40.0 - 30.0)) * 0.25;
  }
}
