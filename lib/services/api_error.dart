enum APIErrorType {
  invalidURL,
  requestFailed,
  invalidResponse,
  decodingFailed,
  serverError,
  securityError,
  sslPinningFailed,
  rateLimited,
  timeout,
}

class APIException implements Exception {
  final APIErrorType type;
  final String message;
  final dynamic originalError;

  APIException({
    required this.type,
    required this.message,
    this.originalError,
  });

  @override
  String toString() {
    switch (type) {
      case APIErrorType.invalidURL:
        return 'Invalid URL configuration.';
      case APIErrorType.requestFailed:
        return 'Network request failed: $message';
      case APIErrorType.invalidResponse:
        return 'Received invalid response from server.';
      case APIErrorType.decodingFailed:
        return 'Failed to process server data.';
      case APIErrorType.serverError:
        return 'Server error: $message';
      case APIErrorType.securityError:
        return 'Security validation failed: $message';
      case APIErrorType.sslPinningFailed:
        return 'SSL certificate validation failed. Connection may be compromised.';
      case APIErrorType.rateLimited:
        return 'Too many requests. Please try again later.';
      case APIErrorType.timeout:
        return 'Request timed out. Please check your connection.';
    }
  }
}
