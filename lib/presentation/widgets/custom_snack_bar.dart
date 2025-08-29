import 'package:flutter/material.dart';
import 'package:animated_snack_bar/animated_snack_bar.dart';

/* ----------------------------------------------------------
   Convenience wrappers around animated_snack_bar
   ---------------------------------------------------------- */

/// Shows a SUCCESS snack-bar
void showSuccessSnackBar({
  required BuildContext context,
  required String message,
}) {
  AnimatedSnackBar.material(
    message,
    type: AnimatedSnackBarType.success,
    mobilePositionSettings: const MobilePositionSettings(left: 16, right: 16),
    duration: const Duration(seconds: 3),
  ).show(context);
}

/// Shows an ERROR snack-bar
void showErrorSnackBar({
  required BuildContext context,
  required String message,
}) {
  AnimatedSnackBar.material(
    message,
    type: AnimatedSnackBarType.error,
    mobilePositionSettings: const MobilePositionSettings(left: 16, right: 16),
    duration: const Duration(seconds: 3),
  ).show(context);
}

/// Shows an INFO snack-bar
void showInfoSnackBar({
  required BuildContext context,
  required String message,
}) {
  AnimatedSnackBar.material(
    message,
    type: AnimatedSnackBarType.info,
    mobilePositionSettings: const MobilePositionSettings(left: 16, right: 16),
    duration: const Duration(seconds: 3),
  ).show(context);
}

/// Shows a WARNING snack-bar (bonus)
void showWarningSnackBar({
  required BuildContext context,
  required String message,
}) {
  AnimatedSnackBar.material(
    message,
    type: AnimatedSnackBarType.warning,
    mobilePositionSettings: const MobilePositionSettings(left: 16, right: 16),
    duration: const Duration(seconds: 3),
  ).show(context);
}
