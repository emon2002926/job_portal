class SignUpResponseModel {
  final String? message; // for success
  final Map<String, List<String>>? errors; // for validation errors

  SignUpResponseModel({this.message, this.errors});

  factory SignUpResponseModel.fromJson(Map<String, dynamic> json) {
    // Case 1: success response with "message"
    if (json.containsKey('message')) {
      return SignUpResponseModel(
        message: json['message'],
      );
    }

    // Case 2: error response (e.g. 400 Bad Request)
    final errors = <String, List<String>>{};
    json.forEach((key, value) {
      if (value is List) {
        errors[key] = value.map((e) => e.toString()).toList();
      }
    });

    return SignUpResponseModel(errors: errors);
  }

  /// Convert all error messages into a single string for Snackbar
  String get errorMessage {
    if (errors == null || errors!.isEmpty) return '';
    return errors!.entries
        .map((entry) => "${entry.key}: ${entry.value.join(', ')}")
        .join("\n");
  }
}