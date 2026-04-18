import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../utils/app_colors.dart';
import '../utils/app_text_style.dart';

/// A global loading overlay with a rotating football animation.
/// 
/// Usage:
/// ```dart
/// // Show loading
/// FootballLoadingOverlay.show();
/// 
/// // Hide loading
/// FootballLoadingOverlay.hide();
/// ```
class FootballLoadingOverlay {
  static OverlayEntry? _overlayEntry;
  static bool _isVisible = false;

  /// Shows the loading overlay
  static void show({String? message}) {
    if (_isVisible) return;
    
    _isVisible = true;
    _overlayEntry = OverlayEntry(
      builder: (context) => _FootballLoadingWidget(message: message),
    );
    
    // Get the overlay from the navigator
    final overlay = Get.overlayContext?.findRootAncestorStateOfType<OverlayState>();
    if (overlay != null) {
      overlay.insert(_overlayEntry!);
    }
  }

  /// Hides the loading overlay
  static void hide() {
    if (!_isVisible) return;
    
    _overlayEntry?.remove();
    _overlayEntry = null;
    _isVisible = false;
  }

  /// Check if loading is currently visible
  static bool get isVisible => _isVisible;
}

class _FootballLoadingWidget extends StatefulWidget {
  final String? message;

  const _FootballLoadingWidget({this.message});

  @override
  State<_FootballLoadingWidget> createState() => _FootballLoadingWidgetState();
}

class _FootballLoadingWidgetState extends State<_FootballLoadingWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 1000),
      vsync: this,
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: Container(
        color:Colors. transparent,
        width: double.infinity,
        height: double.infinity,
        child: Center(
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 40.w, vertical: 30.h),
            decoration: BoxDecoration(
              color: Colors.transparent,
              borderRadius: BorderRadius.circular(16.r),
              boxShadow: [
                BoxShadow(
                  color: Colors.transparent,
                  blurRadius: 20,
                  spreadRadius: 5,
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Rotating Football Emoji ⚽
                AnimatedBuilder(
                  animation: _controller,
                  builder: (context, child) {
                    return Transform.rotate(
                      angle: _controller.value * 2 * math.pi,
                      child: child,
                    );
                  },
                  child: Text(
                    '⚽',
                    style: TextStyle(fontSize: 60.sp),
                  ),
                ),
                
              ],
            ),
          ),
        ),
      ),
    );
  }
}
