/// Utility class containing static validators for form fields.
/// Used with TextFormField's [validator] parameter.
class Validators {
  // Private constructor — this class should never be instantiated.
  Validators._();

  // ---------------------------------------------------------------------------
  // Email regex breakdown:
  //   ^[a-zA-Z0-9._%+-]+   local part: letters, digits, dots, underscores,
  //                         percent, plus, hyphen (e.g. "john.doe+filter")
  //   @                     literal @ symbol
  //   [a-zA-Z0-9.-]+        domain name (e.g. "gmail", "company.co")
  //   \.                    literal dot before the TLD
  //   [a-zA-Z]{2,}$         TLD: at least 2 letters (e.g. com, org, io, co.uk)
  // ---------------------------------------------------------------------------
  static final RegExp _emailRegex = RegExp(
    r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
  );

  // ---------------------------------------------------------------------------
  // Password regex breakdown (all rules must pass simultaneously):
  //   (?=.*[A-Z])           at least one uppercase letter
  //   (?=.*[0-9])           at least one digit
  //   (?=.*[!@#\$%^&*])    at least one special character from the set
  //   .{8,}                 minimum total length of 8 characters
  // ---------------------------------------------------------------------------
  static final RegExp _passwordRegex = RegExp(
    r'^(?=.*[A-Z])(?=.*[0-9])(?=.*[!@#\$%^&*]).{8,}$',
  );

  /// Validates a full name — must not be empty and at least 2 characters.
  static String? name(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Full name is required';
    }
    if (value.trim().length < 2) {
      return 'Name must be at least 2 characters';
    }
    return null; // null means valid
  }

  /// Validates an email address using [_emailRegex].
  static String? email(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Email is required';
    }
    if (!_emailRegex.hasMatch(value.trim())) {
      return 'Enter a valid email address (e.g. user@example.com)';
    }
    return null;
  }

  /// Validates a password using [_passwordRegex].
  /// Requires min 8 chars, one uppercase, one digit, one special character.
  static String? password(String? value) {
    if (value == null || value.isEmpty) {
      return 'Password is required';
    }
    if (value.length < 8) {
      return 'Password must be at least 8 characters';
    }
    if (!_passwordRegex.hasMatch(value)) {
      return 'Must include an uppercase letter, a number, and a special character (!@#\$%^&*)';
    }
    return null;
  }

  /// Validates that [value] matches the original [password].
  static String? confirmPassword(String? value, String password) {
    if (value == null || value.isEmpty) {
      return 'Please confirm your password';
    }
    if (value != password) {
      return 'Passwords do not match';
    }
    return null;
  }
}
