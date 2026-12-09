import 'package:flutter/material.dart';

import '../theme/app_colors.dart';

/// Network photo with a loading indicator, an error placeholder and a fade-in.
class AppNetworkImage extends StatelessWidget {
  const AppNetworkImage({
    super.key,
    required this.url,
    this.width,
    this.height,
    this.fit = BoxFit.cover,
    this.borderRadius = BorderRadius.zero,
    this.fallbackIcon = Icons.image_outlined,
  });

  final String url;
  final double? width;
  final double? height;
  final BoxFit fit;
  final BorderRadius borderRadius;
  final IconData fallbackIcon;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      height: height,
      child: ClipRRect(
        borderRadius: borderRadius,
        child: Image.network(
          url,
          width: width,
          height: height,
          fit: fit,
          frameBuilder: (context, child, frame, wasSynchronouslyLoaded) {
            if (frame == null) {
              return _Placeholder(width: width, height: height, showSpinner: true);
            }
            if (wasSynchronouslyLoaded) return child;
            return TweenAnimationBuilder<double>(
              tween: Tween<double>(begin: 0, end: 1),
              duration: const Duration(milliseconds: 400),
              curve: Curves.easeOut,
              builder: (context, value, child) => Opacity(opacity: value, child: child),
              child: child,
            );
          },
          errorBuilder: (context, error, stackTrace) => _Placeholder(
            width: width,
            height: height,
            icon: fallbackIcon,
          ),
        ),
      ),
    );
  }
}

class _Placeholder extends StatelessWidget {
  const _Placeholder({
    this.width,
    this.height,
    this.icon = Icons.image_outlined,
    this.showSpinner = false,
  });

  final double? width;
  final double? height;
  final IconData icon;
  final bool showSpinner;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      color: AppColors.surfaceMuted,
      alignment: Alignment.center,
      child: showSpinner
          ? const SizedBox(
              width: 20,
              height: 20,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                color: AppColors.textSecondary,
              ),
            )
          : Icon(icon, size: 28, color: AppColors.textSecondary),
    );
  }
}
