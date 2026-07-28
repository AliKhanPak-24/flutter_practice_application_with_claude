extension StringExtensions on String {
  bool get isValidEmail => RegExp(r'^[\w.+-]+@[\w-]+\.[\w.-]+$').hasMatch(trim());

  // Named to avoid colliding with GetX's own `capitalize` extension on String.
  String toCapitalized() => isEmpty ? this : '${this[0].toUpperCase()}${substring(1)}';

  String orDefault({String ifEmpty = 'N/A'}) => trim().isEmpty ? ifEmpty : this;
}

extension NullableStringExtensions on String? {
  bool get isNullOrEmpty => this == null || this!.trim().isEmpty;
}
