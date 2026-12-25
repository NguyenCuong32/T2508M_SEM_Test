/// Domain exception raised when fetching places from the backend API fails.
class PlaceApiException implements Exception {
  final String message;
  final int? statusCode;

  const PlaceApiException(this.message, {this.statusCode});

  @override
  String toString() {
    if (statusCode != null) {
      return 'PlaceApiException($statusCode): $message';
    }
    return 'PlaceApiException: $message';
  }
}
