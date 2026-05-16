class Validators {
  static String? validateEmail(String value) {
    if (value.isEmpty) {
      return "Email is required";
    }

    return null;
  }
}