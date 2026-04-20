import 'package:flutter/material.dart';
import '../theme.dart';

class ToastBanner extends StatefulWidget {
  final String message;
  final bool isVisible;
  final VoidCallback onClose;

  const ToastBanner({super.key, required this.message, required this.isVisible, required this.onClose});

  @override
  State<ToastBanner> createState() => _ToastBannerState();
}

class _ToastBannerState extends State<ToastBanner> with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 250));
  late final Animation<Offset> _offset = Tween(begin: const Offset(0, 1), end: const Offset(0, 0)).animate(
    CurvedAnimation(parent: _ctrl, curve: Curves.easeOut),
  );

  @override
  void didUpdateWidget(covariant ToastBanner oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isVisible && !oldWidget.isVisible) {
      _ctrl.forward();
      Future.delayed(const Duration(seconds: 2), () {
        if (mounted && widget.isVisible) widget.onClose();
      });
    } else if (!widget.isVisible && oldWidget.isVisible) {
      _ctrl.reverse();
    }
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      ignoring: !widget.isVisible,
      child: Align(
        alignment: Alignment.bottomCenter,
        child: SlideTransition(
          position: _offset,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Material(
              elevation: 0,
              borderRadius: BorderRadius.circular(16),
              color: AppColors.text,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.check_circle_rounded, size: 18, color: Colors.white),
                    const SizedBox(width: 10),
                    Flexible(
                      child: Text(widget.message, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600)),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
