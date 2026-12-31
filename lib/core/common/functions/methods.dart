import 'package:intl/intl.dart';
import 'dart:ui' as ui;
import 'dart:io';
import 'package:video_player/video_player.dart';

class Methods {
  static String ordinalSuffix(int day) {
    if (day >= 11 && day <= 13) return 'th';
    switch (day % 10) {
      case 1:
        return 'st';
      case 2:
        return 'nd';
      case 3:
        return 'rd';
      default:
        return 'th';
    }
  }

  static String formatDate(DateTime now) {
    return DateFormat('yyyy-MM-dd').format(now);
  }

  static DateTime isoToDateTime(DateTime date, String time) {
    // Accepts "HH:mm", "HH:mm:ss" or "HH:mm:ss.SSS"
    final parts = time.split('.').first.split(':').map(int.parse).toList();

    return DateTime(
      date.year,
      date.month,
      date.day,
      parts[0],
      parts[1],
      parts.length > 2 ? parts[2] : 0,
    );
  }

  static DateTime getDayDateTime(DateTime now) {
    return DateTime(now.year, now.month, now.day);
  }

  static Future<(int, int)> imageSize(String path) async {
    final buffer = await ui.ImmutableBuffer.fromFilePath(path);
    final descriptor = await ui.ImageDescriptor.encoded(buffer);
    final size = (descriptor.width, descriptor.height);
    descriptor.dispose();
    buffer.dispose();
    return size;
  }

  static Future<(int, int)> videoSize(String path) async {
    final controller = VideoPlayerController.file(File(path));
    try {
      await controller.initialize();
      final size = controller.value.size;
      return (size.width.round(), size.height.round());
    } finally {
      await controller.dispose();
    }
  }
}
