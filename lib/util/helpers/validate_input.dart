class ValidateInput {
  String? validateInput({
    required String value,
    required String type, // 'string' ou 'number'
    bool isEmail = false,
    int? minLength,
    bool mustContainUppercase = false,
    bool mustContainNumber = false,
    bool mustContainSpecialChar = false,
    num? minValue,
    num? maxValue,
  }) {
    final trimmedValue = value.trim();

    if (trimmedValue.isEmpty) {
      return 'Ce champ est requis.';
    }

    if (type == 'number') {
      final number = num.tryParse(trimmedValue);
      if (number == null) {
        return 'Veuillez entrer un nombre valide.';
      }
      if (minValue != null && number < minValue) {
        return 'La valeur doit être supérieure ou égale à $minValue.';
      }
      if (maxValue != null && number > maxValue) {
        return 'La valeur doit être inférieure ou égale à $maxValue.';
      }
    }

    if (type == 'string') {
      if (minLength != null && trimmedValue.length < minLength) {
        return 'Minimum $minLength caractères requis.';
      }
      if (mustContainUppercase && !RegExp(r'[A-Z]').hasMatch(trimmedValue)) {
        return 'Au moins une lettre majuscule requise.';
      }
      if (mustContainNumber && !RegExp(r'\d').hasMatch(trimmedValue)) {
        return 'Au moins un chiffre requis.';
      }
      if (mustContainSpecialChar &&
          !RegExp(r'[!@#\$&*~%^+=<>?/\\\[\]{}|_\-]').hasMatch(trimmedValue)) {
        return 'Au moins un caractère spécial requis.';
      }
      if (isEmail) {
        final emailRegex = RegExp(
          r"^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$",
        );
        if (!emailRegex.hasMatch(trimmedValue)) {
          return 'Adresse e-mail invalide.';
        }
      }
    }

    return null; // Tout est valide
  }
}
