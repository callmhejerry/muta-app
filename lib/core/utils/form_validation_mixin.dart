mixin FormValidationMixin {
  /// Validates an email address.
  String? validateEmail(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Email is required';
    }

    final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    if (!emailRegex.hasMatch(value.trim())) {
      return 'Enter a valid email address';
    }

    return null;
  }

  /// Validates a password (you can expand this).
  String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'Password is required';
    }

    if (value.length < 8) {
      return 'Password must be at least 8 characters';
    }

    return null;
  }

  String? validateFullName(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Full name is required';
    }

    final parts = value.trim().split(RegExp(r'\s+'));
    if (parts.length < 2) {
      return 'Enter your first and last name';
    }

    return null;
  }

  String? validateYearsOfExp(String? value) {
    if (value == null || value.isEmpty) return "Field cannot be empty";
    if (int.tryParse(value) == null) {
      return "Please input a validate years of experience";
    }

    return null;
  }

  String? validateAge(String? value) {
    if (value == null || int.parse(value) <= 0) {
      return "Please input a valid age";
    }

    return null;
  }

  String? validateGender(String? value) {
    if (value == null || value.isEmpty) return 'Gender cannot be empty';
    if (value.toLowerCase() != "male" && value.toLowerCase() != "female") {
      return "Please input a valid gender (male | female)";
    }

    return null;
  }
}
