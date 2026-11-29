import 'package:flutter/material.dart';

/// Every colour used by the app (brand palette from the mobile UI design).
abstract final class AppColors {
  /// Brand teal: filled buttons, selected states, pills, section titles.
  static const primary = Color(0xFF036786);

  /// Text and icons on top of [primary].
  static const onPrimary = Color(0xFFFFFFFF);

  /// Bright blue page titles ("Your bids", "Trending") and the logo stripe.
  static const titleAccent = Color(0xFF1DC3FF);

  /// Light teal: card borders, summary boxes, soft pills.
  static const brandSoft = Color(0xFFCDE1E7);

  /// Home header band.
  static const headerTint = Color(0xFFDEFAFF);

  /// Floating "Sell" button.
  static const sellAccent = Color(0xFF1991EA);

  /// Primary ink: text, filled buttons, selected states.
  static const ink = Color(0xFF1F1F1F);

  /// Secondary text (captions, meta rows).
  static const muted = Color(0xFF6B6B6B);

  /// Body text that is a little softer than [ink] (notification bodies).
  static const body = Color(0xFF4A4A4A);

  /// Hairlines, card borders, dividers.
  static const line = Color(0xFFD9D9D9);

  /// Text field borders.
  static const inputBorder = Color(0xFFBDBDBD);

  /// Grey strips, summary boxes, unread rows.
  static const surface = Color(0xFFF3F3F3);

  /// Soft pills.
  static const soft = brandSoft;

  /// Screen background.
  static const background = Color(0xFFFFFFFF);

  /// Image placeholder / skeleton.
  static const placeholder = Color(0xFFEDEDED);

  /// Text and icons on top of [ink].
  static const onInk = Color(0xFFFFFFFF);

  /// Dims the screen behind bottom sheets.
  static const scrim = Color(0x8A000000);

  /// Darkens a photo under an upload spinner.
  static const photoOverlay = Color(0x73000000);

  /// Full-screen photo viewer background.
  static const photoViewer = Color(0xFF000000);

  static const shadow = Color(0x42000000);

  /// Validation errors (the only non-grey colour, needed for accessibility).
  static const error = Color(0xFFB3261E);
}
