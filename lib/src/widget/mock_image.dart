import "dart:math" as math;

import "package:flutter/widgets.dart";

import "../utils/extension.dart";

/// A turn of the color wheel (0–359) for [seed], the same on every platform.
///
/// Uses a small hash written here because `String.hashCode` is not
/// guaranteed to be the same between runs, Dart versions or the VM and web.
int stableHue(String seed) {
  var hash = 7;
  for (final unit in seed.codeUnits) {
    hash = (hash * 31 + unit) & 0x7FFFFFFF;
  }
  return hash % 360;
}

const _white = Color(0xFFFFFFFF);
const _textShadow = [Shadow(color: Color(0x66000000), blurRadius: 4)];

/// A colorful placeholder picture that works without the internet.
///
/// It shows a color gradient with its size written on it (like
/// "300 × 200"), or your own [text]. Use it where a real photo will go
/// later, or in tests where network images are a problem.
///
/// ```dart
/// const MockImage(width: 300, height: 200)
/// const MockImage(height: 180, text: "Banner")   // fills the width it gets
/// MockImage(width: 64, height: 64, seed: product.id) // same colors every time
/// ```
///
/// The colors are picked once, when the widget first appears, so they do not
/// change when the screen rebuilds. With `Mockup.seed(42)` they are the same
/// on every run. Pass [seed] to tie the colors to something, like an ID.
class MockImage extends StatefulWidget {
  /// Creates a placeholder picture.
  ///
  /// If [width] or [height] is left out, the picture fills the space its
  /// parent gives it.
  const MockImage({
    super.key,
    this.width,
    this.height,
    this.text,
    this.seed,
    this.borderRadius,
    this.semanticLabel,
  });

  /// The width. Leave it out to fill the width the parent gives.
  final double? width;

  /// The height. Leave it out to fill the height the parent gives.
  final double? height;

  /// The words to show. If `null`, the picture shows its own size.
  final String? text;

  /// Picks the colors. The same seed always gives the same colors.
  final String? seed;

  /// Rounds the corners, for example `BorderRadius.circular(12)`.
  final BorderRadiusGeometry? borderRadius;

  /// What a screen reader says. Defaults to "Placeholder image".
  final String? semanticLabel;

  @override
  State<MockImage> createState() => _MockImageState();
}

class _MockImageState extends State<MockImage> {
  late int _hue;

  @override
  void initState() {
    super.initState();
    _hue = _pickHue();
  }

  @override
  void didUpdateWidget(MockImage oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.seed != oldWidget.seed) _hue = _pickHue();
  }

  int _pickHue() {
    final seed = widget.seed;
    return seed == null ? mockupRandom.nextInt(360) : stableHue(seed);
  }

  @override
  Widget build(BuildContext context) {
    final width = widget.width;
    final height = widget.height;
    final Widget picture = width != null && height != null
        ? _picture(width, height)
        : LayoutBuilder(
            builder: (context, constraints) {
              final w = width ??
                  (constraints.hasBoundedWidth ? constraints.maxWidth : 100.0);
              final h = height ??
                  (constraints.hasBoundedHeight
                      ? constraints.maxHeight
                      : w * 0.75);
              return _picture(w, h);
            },
          );
    return Semantics(
      label: widget.semanticLabel ?? "Placeholder image",
      image: true,
      child: ExcludeSemantics(child: picture),
    );
  }

  Widget _picture(double width, double height) {
    final label = widget.text ?? "${width.round()} × ${height.round()}";
    final fontSize = (math.min(width, height) / 6).clamp(10.0, 32.0);
    return SizedBox(
      width: width,
      height: height,
      child: DecoratedBox(
        decoration: BoxDecoration(
          borderRadius: widget.borderRadius,
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              HSLColor.fromAHSL(1, _hue.toDouble(), 0.6, 0.6).toColor(),
              HSLColor.fromAHSL(1, ((_hue + 45) % 360).toDouble(), 0.6, 0.42)
                  .toColor(),
            ],
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(8),
          child: Center(
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                label,
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: _white,
                  fontSize: fontSize,
                  fontWeight: FontWeight.w600,
                  shadows: _textShadow,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
