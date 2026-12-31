/// The server answered with an error status.
class ApiException implements Exception {
  const ApiException(this.status);

  final int status;
}

abstract class ChoirApi {
  /// Sends one recording. Sending the same id twice keeps one copy.
  ///
  /// Throws a SocketException with no network, or an [ApiException]:
  /// 401 signed out, 413 larger than the server allows, 429 too many
  /// requests, 5xx server fault.
  Future<void> upload(String id, List<int> bytes);
}
