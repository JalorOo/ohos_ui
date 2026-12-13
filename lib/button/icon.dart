import 'dart:ui' show ImageFilter;

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../effect.dart';
import '../scale.dart';

class HarmonyIconButton extends StatefulWidget {
  final VoidCallback? onTap;
  final String iconName;
  final Color backgroundColor;
  final Color darkBackgroundColor;
  final Color? iconColor;
  final double buttonSize, iconSize;

  /// Enables the blurred background and highlight border together.
  final bool useFrostedEffect;

  const HarmonyIconButton({
    super.key,
    this.onTap,
    this.iconName = "xmark",
    this.backgroundColor = const Color(0xfff4f6f5),
    this.darkBackgroundColor = const Color(0xff393939),
    this.iconColor,
    this.iconSize = 24,
    this.buttonSize = 40,
    this.useFrostedEffect = true,
  });

  @override
  State<HarmonyIconButton> createState() => _HarmonyIconButtonState();
}

class _HarmonyIconButtonState extends State<HarmonyIconButton> {
  bool _isPressed = false;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final color = isDark ? widget.darkBackgroundColor : widget.backgroundColor;

    final iconColor =
        widget.iconColor ?? (isDark ? Colors.white : Colors.black87);
    final buttonColor = widget.useFrostedEffect
        ? color.withOpacity(isDark ? 0.24 : 0.52)
        : color;

    final button = Container(
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: _isPressed
            ? Color.lerp(buttonColor, Colors.black, 0.1)
            : buttonColor,
        border: widget.useFrostedEffect
            ? Border.all(
                color: isDark ? Colors.white.withOpacity(0.5) : Colors.white,
                width: 1.2,
              )
            : null,
      ),
      width: widget.buttonSize,
      height: widget.buttonSize,
      alignment: Alignment.center,
      child: SvgPicture.asset(
        "res/icons/${widget.iconName}.svg",
        package: "ohos_ui",
        width: getIconScaleSize(widget.iconName, widget.iconSize),
        height: getIconScaleSize(widget.iconName, widget.iconSize),
        colorFilter: ColorFilter.mode(iconColor, BlendMode.srcIn),
      ),
    );

    return GestureDetector(
      onTapDown: (_) => setState(() => _isPressed = true),
      onTapUp: (_) => setState(() => _isPressed = false),
      onTapCancel: () => setState(() => _isPressed = false),
      onTap: widget.onTap,
      child: Center(
        child: CustomPaint(
          painter: OuterShadowPainter(
            color: Colors.black.withOpacity(
              isDark ? 0.24 : 0.14,
            ),
            blurRadius: 8,
            spreadRadius: 0,
            offset: Offset.zero,
          ),
          child: widget.useFrostedEffect
              ? ClipOval(
            child: BackdropFilter(
              filter: ImageFilter.blur(
                sigmaX: 3,
                sigmaY: 3,
              ),
              child: button,
            ),
          )
              : button,
        ),
      ),
    );
  }
}
