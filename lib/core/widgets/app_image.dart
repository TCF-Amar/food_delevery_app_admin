import 'package:flutter/material.dart';

enum _ImageType { asset, network }

class AppImage extends StatelessWidget {
  const AppImage.asset(
    this.path, {
    super.key,
    this.width,
    this.height,
    this.fit = BoxFit.cover,
    this.borderRadius,
    this.placeholder,
    this.errorWidget,
  }) : _type = _ImageType.asset;

  const AppImage.network(
    this.path, {
    super.key,
    this.width,
    this.height,
    this.fit = BoxFit.cover,
    this.borderRadius,
    this.placeholder,
    this.errorWidget,
  }) : _type = _ImageType.network;

  final String path;
  final double? width;
  final double? height;
  final BoxFit fit;
  final BorderRadius? borderRadius;
  final Widget? placeholder;
  final Widget? errorWidget;
  final _ImageType _type;

  @override
  Widget build(BuildContext context) {
    final image = _buildImage();

    if (borderRadius != null) {
      return ClipRRect(borderRadius: borderRadius!, child: image);
    }

    return image;
  }

  Widget _buildImage() {
    return switch (_type) {
      _ImageType.asset => _buildAsset(),
      _ImageType.network => _buildNetwork(),
    };
  }

  Widget _buildAsset() {
    return Image.asset(
      path,
      width: width,
      height: height,
      fit: fit,
      errorBuilder: (_, __, ___) => _errorFallback(),
    );
  }

  Widget _buildNetwork() {
    return Image.network(
      path,
      width: width,
      height: height,
      fit: fit,
      loadingBuilder: (_, child, loadingProgress) {
        if (loadingProgress == null) return child; // Loaded
        return placeholder ?? _defaultPlaceholder();
      },
      errorBuilder: (_, __, ___) => _errorFallback(),
    );
  }

  Widget _defaultPlaceholder() {
    return SizedBox(
      width: width,
      height: height,
      child: const ColoredBox(
        color: Color(0xFFE0E0E0),
        child: Center(
          child: CircularProgressIndicator(strokeWidth: 2),
        ),
      ),
    );
  }

  Widget _errorFallback() {
    return errorWidget ??
        SizedBox(
          width: width,
          height: height,
          child: const ColoredBox(
            color: Color(0xFFF5F5F5),
            child: Center(
              child: Icon(Icons.broken_image_outlined, color: Colors.grey),
            ),
          ),
        );
  }
}
