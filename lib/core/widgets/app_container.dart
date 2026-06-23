import 'package:flutter/material.dart';
import 'package:foodie_admin/core/theme/theme_extension.dart';

enum ContainerVariant { primary, secondary, card, outline, transparent }

class AppContainer extends StatelessWidget {
  final VoidCallback? onTap;
  final VoidCallback? onDoubleTap;
  final VoidCallback? onLongPress;
  final HitTestBehavior? behavior;
  final Widget? child;
  final double? width;
  final double? height;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;
  final Color? color;
  final Decoration? decoration;
  final Decoration? foregroundDecoration;
  final AlignmentGeometry? alignment;
  final Clip? clipBehavior;
  final bool expand;
  final Matrix4? transform;
  final AlignmentGeometry? transformAlignment;
  final ContainerVariant variant;
  final BorderRadius? borderRadius;
  final BoxBorder? border;

  const AppContainer({
    super.key,
    this.child,
    this.width,
    this.height,
    this.padding,
    this.margin,
    this.color,
    this.decoration,
    this.foregroundDecoration,
    this.alignment,
    this.clipBehavior,
    this.expand = false,
    this.transform,
    this.transformAlignment,
    this.variant = ContainerVariant.transparent,
    this.borderRadius,
    this.border,
    this.onTap,
    this.onDoubleTap,
    this.onLongPress,
    this.behavior,
  });

  const AppContainer.primary({
    super.key,
    this.child,
    this.width,
    this.height,
    this.padding,
    this.margin,
    this.color,
    this.alignment,
    this.expand = false,
    this.borderRadius,
  })  : variant = ContainerVariant.primary,
        decoration = null,
        foregroundDecoration = null,
        clipBehavior = null,
        transform = null,
        transformAlignment = null,
        border = null,
        onTap = null,
        onDoubleTap = null,
        onLongPress = null,
        behavior = null;

  const AppContainer.secondary({
    super.key,
    this.child,
    this.width,
    this.height,
    this.padding,
    this.margin,
    this.color,
    this.alignment,
    this.expand = false,
    this.borderRadius,
  })  : variant = ContainerVariant.secondary,
        decoration = null,
        foregroundDecoration = null,
        clipBehavior = null,
        transform = null,
        transformAlignment = null,
        border = null,
        onTap = null,
        onDoubleTap = null,
        onLongPress = null,
        behavior = null;

  const AppContainer.card({
    super.key,
    this.child,
    this.width,
    this.height,
    this.padding,
    this.margin,
    this.color,
    this.alignment,
    this.expand = false,
    this.borderRadius,
  })  : variant = ContainerVariant.card,
        decoration = null,
        foregroundDecoration = null,
        clipBehavior = Clip.antiAlias,
        transform = null,
        transformAlignment = null,
        border = null,
        onTap = null,
        onDoubleTap = null,
        onLongPress = null,
        behavior = null;

  const AppContainer.outline({
    super.key,
    this.child,
    this.width,
    this.height,
    this.padding,
    this.margin,
    this.color,
    this.alignment,
    this.expand = false,
    this.borderRadius,
    this.border,
  })  : variant = ContainerVariant.outline,
        decoration = null,
        foregroundDecoration = null,
        clipBehavior = null,
        transform = null,
        transformAlignment = null,
        onTap = null,
        onDoubleTap = null,
        onLongPress = null,
        behavior = null;

  @override
  Widget build(BuildContext context) {
    Decoration? finalDecoration = decoration;
    Color? finalColor = color;

    if (decoration == null && color == null) {
      switch (variant) {
        case ContainerVariant.primary:
          finalDecoration = BoxDecoration(
            color: context.colors.primary,
            borderRadius: borderRadius ?? BorderRadius.circular(8),
          );
          break;
        case ContainerVariant.secondary:
          finalDecoration = BoxDecoration(
            color: context.colors.secondary,
            borderRadius: borderRadius ?? BorderRadius.circular(8),
          );
          break;
        case ContainerVariant.card:
          finalDecoration = BoxDecoration(
            color: context.isDark
                ? context.colors.surface
                : context.colors.white,
            borderRadius: borderRadius ?? BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.1),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          );
          break;
        case ContainerVariant.outline:
          finalDecoration = BoxDecoration(
            color: Colors.transparent,
            borderRadius: borderRadius ?? BorderRadius.circular(8),
            border:
                border ?? Border.all(color: context.colors.border, width: 1.5),
          );
          break;
        case ContainerVariant.transparent:
          finalColor = Colors.transparent;
          break;
      }
    }

    Widget container = Container(
      width: width,
      height: height,
      padding: padding,
      margin: margin,
      color: finalColor,
      decoration: finalDecoration,
      foregroundDecoration: foregroundDecoration,
      alignment: alignment,
      clipBehavior: clipBehavior ?? Clip.none,
      constraints: expand ? const BoxConstraints.expand() : null,
      transform: transform,
      transformAlignment: transformAlignment ?? Alignment.center,
      child: child,
    );
    if (onTap != null || onDoubleTap != null || onLongPress != null) {
      container = GestureDetector(
        onTap: onTap,
        onDoubleTap: onDoubleTap,
        onLongPress: onLongPress,
        behavior: behavior ?? HitTestBehavior.opaque,
        child: container,
      );
    }
    return container;
  }
}
