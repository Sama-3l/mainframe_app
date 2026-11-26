class ApiConfig {
  String? baseUrl;

  String imageUrl(String mediaId) => '$baseUrl/v1/media/$mediaId';
}
