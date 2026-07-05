import 'package:flutter/material.dart';

/// Fade transition between pages.
class FadePageRoute<T> extends PageRouteBuilder<T> {
  final Widget page;

  FadePageRoute({required this.page})
      : super(
          transitionDuration: const Duration(milliseconds: 300),
          reverseTransitionDuration: const Duration(milliseconds: 300),
          pageBuilder: (context, animation, secondaryAnimation) => page,
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return FadeTransition(
              opacity: CurvedAnimation(
                parent: animation,
                curve: Curves.easeInOut,
              ),
              child: child,
            );
          },
        );
}

/// Slide up from bottom transition.
class SlideUpPageRoute<T> extends PageRouteBuilder<T> {
  final Widget page;

  SlideUpPageRoute({required this.page})
      : super(
          transitionDuration: const Duration(milliseconds: 300),
          reverseTransitionDuration: const Duration(milliseconds: 300),
          pageBuilder: (context, animation, secondaryAnimation) => page,
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            final curvedAnimation = CurvedAnimation(
              parent: animation,
              curve: Curves.easeOutCubic,
              reverseCurve: Curves.easeInCubic,
            );

            return SlideTransition(
              position: Tween<Offset>(
                begin: const Offset(0.0, 1.0),
                end: Offset.zero,
              ).animate(curvedAnimation),
              child: FadeTransition(
                opacity: Tween<double>(begin: 0.0, end: 1.0)
                    .animate(curvedAnimation),
                child: child,
              ),
            );
          },
        );
}

/// Shared axis transition (horizontal scale + fade).
class SharedAxisPageRoute<T> extends PageRouteBuilder<T> {
  final Widget page;

  SharedAxisPageRoute({required this.page})
      : super(
          transitionDuration: const Duration(milliseconds: 300),
          reverseTransitionDuration: const Duration(milliseconds: 300),
          pageBuilder: (context, animation, secondaryAnimation) => page,
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            final curvedAnimation = CurvedAnimation(
              parent: animation,
              curve: Curves.easeInOut,
            );

            // Incoming page: fade in + slight scale up
            final fadeIn = Tween<double>(begin: 0.0, end: 1.0)
                .animate(curvedAnimation);
            final scaleIn = Tween<double>(begin: 0.92, end: 1.0)
                .animate(curvedAnimation);

            // Outgoing page: fade out + slight scale down
            final secondaryCurved = CurvedAnimation(
              parent: secondaryAnimation,
              curve: Curves.easeInOut,
            );
            final fadeOut = Tween<double>(begin: 1.0, end: 0.0)
                .animate(secondaryCurved);
            final scaleOut = Tween<double>(begin: 1.0, end: 1.08)
                .animate(secondaryCurved);

            return FadeTransition(
              opacity: fadeIn,
              child: ScaleTransition(
                scale: scaleIn,
                child: FadeTransition(
                  opacity: fadeOut,
                  child: ScaleTransition(
                    scale: scaleOut,
                    child: child,
                  ),
                ),
              ),
            );
          },
        );
}




