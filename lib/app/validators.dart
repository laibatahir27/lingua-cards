/// Form validators shared by Login, Sign up and the other forms.
/// Each returns an error message, or null when the value is fine.
class Validators {
  static String? required(String? v, String message) =>
      (v == null || v.trim().isEmpty) ? message : null;

  static String? email(String? v) {
    final t = (v ?? '').trim();
    if (t.isEmpty) return 'Please enter your email';
    if (!t.contains('@') || t.startsWith('@') || t.endsWith('@')) {
      return 'Please enter a valid email';
    }
    return null;
  }

  static String? password(String? v) {
    if (v == null || v.isEmpty) return 'Please enter a password';
    if (v.length < 6) return 'Password must be at least 6 characters';
    return null;
  }
}
