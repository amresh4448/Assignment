import 'dart:convert';
import 'dart:developer';
import 'dart:typed_data';
import 'package:assignment/app/core/widgets/cpi.dart';
import 'package:flutter/material.dart';

class AppImage extends StatelessWidget {
  final String assetPath;
  final double? width;
  final double? height;
  final Color? color;
  final bool isBase64;
  final BoxFit? fit;

  const AppImage({
    super.key,
    required this.assetPath,
    this.width,
    this.height,
    this.color,
    this.fit,
    this.isBase64 = false,
  });

  String _sanitizePathExtension(String path) {
    if (path.isEmpty) return path;
    final int lastDotIndex = path.lastIndexOf('.');
    if (lastDotIndex == -1) return path;
    final String basePath = path.substring(0, lastDotIndex);
    final String extension = path.substring(lastDotIndex).toLowerCase();
    return '$basePath$extension';
  }

  @override
  Widget build(BuildContext context) {
    String sanitizedPath = assetPath.trim();

    if (sanitizedPath.startsWith('//')) {
      sanitizedPath = 'https:$sanitizedPath';
    }


    final bool hasScheme = sanitizedPath.startsWith('http://') ||
        sanitizedPath.startsWith('https://');
    final bool looksLikeUrl = sanitizedPath.contains('://') ||
        sanitizedPath.startsWith('www.') ||
        RegExp(r'^[a-zA-Z0-9-]+\.[a-zA-Z]{2,}').hasMatch(sanitizedPath);

    if (!hasScheme && looksLikeUrl && !sanitizedPath.startsWith('assets/')) {
      sanitizedPath = 'https://$sanitizedPath';
    }

    sanitizedPath = _sanitizePathExtension(sanitizedPath);

    final bool isNetwork = sanitizedPath.startsWith('http');

    if (isNetwork) {
      return Image.network(
        sanitizedPath,
        width: width,
        height: height,
        fit: fit,
        loadingBuilder: (context, child, loadingProgress) {
          if (loadingProgress == null) return child;
          return SizedBox(
            width: width,
            height: height,
            child: const CPI(isLoading: true),
          );
        },
        errorBuilder: (context, error, stackTrace) {
          return _buildErrorFallback();
        },
      );
    } else if (isBase64) {
      return Image.memory(
        _decodeBase64Image(sanitizedPath),
        width: width,
        height: height,
        fit: fit ?? BoxFit.cover,
        errorBuilder: (context, error, stackTrace) {
          log('AppImage base64 error: $error');
          return _buildErrorFallback();
        },
      );
    } else if (sanitizedPath.endsWith('.png') ||
        sanitizedPath.endsWith('.jpg') ||
        sanitizedPath.endsWith('.jpeg') ||
        sanitizedPath.endsWith('.webp')) {
      return Image.asset(
        sanitizedPath,
        width: width,
        height: height,
        fit: fit,
        errorBuilder: (context, error, stackTrace) {
          return _buildErrorFallback();
        },
      );
    } else {
      return _buildErrorFallback();
    }
  }

  Uint8List _decodeBase64Image(String base64String) {
    final String encodedImage = base64String.split(',').last;
    return base64Decode(encodedImage);
  }

  Widget _buildErrorFallback() {
    return const Icon(Icons.broken_image);
  }
}
