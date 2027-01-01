import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:mainframe_app/core/config/api_config.dart';
import 'package:mainframe_app/core/constants/constants.dart';
import 'package:mainframe_app/core/services/secure_storage.dart';
import 'package:mainframe_app/injection/injection_container.dart';

class CustomCacheImage extends StatefulWidget {
  final String mediaId;
  final bool lowerRes;
  const CustomCacheImage(this.mediaId, {super.key, this.lowerRes = false});

  static String? _token;
  static void clearToken() => _token = null; // call on logout or token change

  @override
  State<CustomCacheImage> createState() => _CustomCacheImageState();
}

class _CustomCacheImageState extends State<CustomCacheImage> {
  @override
  void initState() {
    super.initState();
    if (CustomCacheImage._token == null) _loadToken();
  }

  Future<void> _loadToken() async {
    final token = await sl<SecureStorageService>().read(
      AppConstants.deviceToken,
    );
    CustomCacheImage._token = token;
    if (mounted) setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final placeholder = Container(color: Colors.grey.shade700);
    final token = CustomCacheImage._token;
    if (token == null) return placeholder;

    return CachedNetworkImage(
      imageUrl: sl<ApiConfig>().imageUrl(widget.mediaId),
      cacheKey: widget.mediaId,
      httpHeaders: {'Authorization': 'Bearer $token'},
      memCacheWidth: widget.lowerRes
          ? MediaQuery.of(context).size.width ~/ 1.25
          : null,
      fadeInDuration: Duration.zero,
      fadeOutDuration: Duration.zero,
      placeholder: (_, __) => placeholder,
      errorWidget: (_, __, ___) => const Icon(Icons.broken_image),
      fit: BoxFit.cover,
    );
  }
}
