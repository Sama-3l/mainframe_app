/// Central registry of every backend route string.
/// Base URL is configured on the Dio instance — only paths go here.
/// Never hardcode a route string anywhere else in the codebase.
abstract final class ApiEndpoints {
  static const String health = '/v1/health';

  // ── Auth ─────────────────────────────────────────────────────────
  static const String fetchUser = '/v1/fetchUser';
  static const String getWireframeDetails = '/v1/getWireframeDetails';
  static const String upload = '/v1/uploads';
  static const String images = '/v1/images';
  static const String pair = '/v1/pair';
  static const String unpair = '/v1/unpair';

  static const String loadMedia = '/v1/media';
  static const String uploadV2 = '/v2/uploads';
}
