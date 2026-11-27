import 'package:flutter/material.dart';

/// Keeps content phone-width on wide screens such as Edge.
class CenteredBody extends StatelessWidget {
  const CenteredBody({super.key, required this.child, this.maxWidth = 600});

  final Widget child;
  final double maxWidth;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.topCenter,
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: maxWidth),
        child: child,
      ),
    );
  }
}

/// Network image at 16:10 with a loading state and a fallback icon.
class HotelImage extends StatelessWidget {
  const HotelImage({
    super.key,
    required this.url,
    this.aspectRatio = 16 / 10,
    this.radius = 16,
  });

  final String url;
  final double aspectRatio;
  final double radius;

  @override
  Widget build(BuildContext context) {
    final primary = Theme.of(context).colorScheme.primary;
    return ClipRRect(
      borderRadius: BorderRadius.circular(radius),
      child: AspectRatio(
        aspectRatio: aspectRatio,
        child: Image.network(
          url,
          fit: BoxFit.cover,
          loadingBuilder: (context, child, progress) {
            if (progress == null) return child;
            return Container(
              color: primary.withValues(alpha: 0.08),
              child: const Center(
                child: CircularProgressIndicator(strokeWidth: 2),
              ),
            );
          },
          errorBuilder: (context, error, stack) => Container(
            color: primary.withValues(alpha: 0.1),
            child: Icon(Icons.hotel, size: 48, color: primary),
          ),
        ),
      ),
    );
  }
}