class ErrorResponse {
  final int statusCode;
  final String message;
  final Map<String, dynamic> errors;

  ErrorResponse({
    required this.statusCode,
    required this.message,
    required this.errors,
  });

  factory ErrorResponse.fromJson(Map<String, dynamic> json) {
    return ErrorResponse(
      statusCode: json['statusCode'],
      message: json['message'],
      errors: Map<String, dynamic>.from(json['errors']),
    );
  }
}

class ErrorDetail {
  final String code;
  final String message;

  ErrorDetail({
    required this.code,
    required this.message,
  });

  factory ErrorDetail.fromJson(Map<String, dynamic> json) {
    return ErrorDetail(
      code: json['code'],
      message: json['message'],
    );
  }
}