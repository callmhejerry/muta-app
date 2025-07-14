({double position, String status}) getBMIPointerPosition(double bmi) {
  String status;
  double position;

  if (bmi <= 18.5) {
    // Yellow Zone (0.0 - 0.25)
    position = (bmi / 18.5) * 0.25;
    status = "Underweight";
  } else if (bmi <= 24.9) {
    // Green Zone (0.25 - 0.5)
    position = 0.25 + ((bmi - 18.5) / (24.9 - 18.5)) * 0.25;
    status = "Normal";
  } else if (bmi <= 29.9) {
    // Light Red Zone (0.5 - 0.75)
    position = 0.5 + ((bmi - 24.9) / (29.9 - 24.9)) * 0.25;
    status = "Overweight";
  } else {
    // Dark Red Zone (0.75 - 1.0)
    final cappedBMI = bmi.clamp(30.0, 40.0);
    position = 0.75 + ((cappedBMI - 30.0) / (40.0 - 30.0)) * 0.25;
    status = "Obese";
  }

  return (position: position, status: status);
}
