import 'dart:ui';

import 'package:flutter/material.dart';

class HarmonyPressEffect extends StatefulWidget {
  final Widget child;
  final VoidCallback? onTap;
  final double pressedScale;
  final Duration duration;
  final Curve curve;

  const HarmonyPressEffect({
    super.key,
    required this.child,
    this.onTap,
    this.pressedScale = 0.85,
    this.duration = const Duration(milliseconds: 120),
    this.curve = Curves.easeOut,
  });

  @override
  State<HarmonyPressEffect> createState() => _HarmonyPressEffectState();
}

class _HarmonyPressEffectState extends State<HarmonyPressEffect> {
  double scale = 1.0;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => setState(() => scale = widget.pressedScale),
      onTapCancel: () => setState(() => scale = 1),
      onTapUp: (_) async {
        await Future.delayed(const Duration(milliseconds: 70));
        if (mounted) setState(() => scale = 1);
        widget.onTap?.call();
      },
      child: AnimatedScale(
        scale: scale,
        duration: widget.duration,
        curve: widget.curve,
        child: widget.child,
      ),
    );
  }
}

class OuterShadowPainter extends CustomPainter {
  final Color color;
  final double blurRadius;
  final double spreadRadius;
  final Offset offset;

  const OuterShadowPainter({
    required this.color,
    this.blurRadius = 8,
    this.spreadRadius = 0,
    this.offset = Offset.zero,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;

    // 按钮的圆形区域
    final buttonPath = Path()..addOval(rect);

    // 阴影的形状
    final shadowRect = rect
        .inflate(spreadRadius)
        .shift(offset);

    final shadowPath = Path()..addOval(shadowRect);

    // 为阴影预留足够的绘制空间
    final outerPath = Path()
      ..addRect(
        shadowRect
            .expandToInclude(rect)
            .inflate(blurRadius * 3 + 1),
      );

    // 从外部区域减去按钮区域，形成镂空路径
    final clipPath = Path.combine(
      PathOperation.difference,
      outerPath,
      buttonPath,
    );

    final paint = BoxShadow(
      color: color,
      blurRadius: blurRadius,
    ).toPaint();

    canvas.save();

    // 只允许在圆形按钮外部绘制
    canvas.clipPath(
      clipPath,
      doAntiAlias: true,
    );

    canvas.drawPath(shadowPath, paint);

    canvas.restore();
  }

  @override
  bool shouldRepaint(
      covariant OuterShadowPainter oldDelegate,
      ) {
    return oldDelegate.color != color ||
        oldDelegate.blurRadius != blurRadius ||
        oldDelegate.spreadRadius != spreadRadius ||
        oldDelegate.offset != offset;
  }
}