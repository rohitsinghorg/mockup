import "../utils/extension.dart";
import "text_provider.dart";

/// Makes web links to placeholder photos, accessed through `Mockup.image`.
///
/// The photos come from [picsum.photos](https://picsum.photos) and
/// [randomuser.me](https://randomuser.me), so showing them needs an internet
/// connection. For pictures that work offline, use the `MockImage` and
/// `MockAvatar` widgets.
///
/// Links are picked with the shared random generator, so `Mockup.seed(42)`
/// gives the same links every time.
///
/// ```dart
/// Image.network(Mockup.image.url(width: 400, height: 300));
/// Image.network(Mockup.image.avatarUrl());
/// ```
class ImageUrlProvider {
  ImageUrlProvider._();

  /// The singleton instance of [ImageUrlProvider].
  static final ImageUrlProvider instance = ImageUrlProvider._();

  static const _picsum = "https://picsum.photos";

  /// Returns a link to a random photo of [width] × [height] pixels.
  ///
  /// The same [seed] always gives the same photo. Leave it out to get a
  /// random one. Set [grayscale] for a black-and-white photo, and [blur]
  /// (1 to 10) for a blurry one.
  ///
  /// ```dart
  /// Mockup.image.url(); // "https://picsum.photos/seed/xK3pQ9aL/640/480"
  /// Mockup.image.url(width: 300, height: 200, seed: "cat", grayscale: true);
  /// // "https://picsum.photos/seed/cat/300/200?grayscale"
  /// ```
  String url({
    int width = 640,
    int height = 480,
    String? seed,
    bool grayscale = false,
    int? blur,
  }) {
    if (width < 1) throw RangeError.range(width, 1, null, "width");
    if (height < 1) throw RangeError.range(height, 1, null, "height");
    if (blur != null) RangeError.checkValueInInterval(blur, 1, 10, "blur");

    final key =
        Uri.encodeComponent(seed ?? TextProvider.instance.alphanumeric(8));
    final options = [
      if (grayscale) "grayscale",
      if (blur != null) "blur=$blur",
    ];
    final query = options.isEmpty ? "" : "?${options.join("&")}";
    return "$_picsum/seed/$key/$width/$height$query";
  }

  /// Returns a link to a random square photo of [size] × [size] pixels.
  ///
  /// See [url] for the other options.
  ///
  /// ```dart
  /// Mockup.image.square(size: 200); // "https://picsum.photos/seed/Tb81nQzE/200/200"
  /// ```
  String square({
    int size = 400,
    String? seed,
    bool grayscale = false,
    int? blur,
  }) =>
      url(
        width: size,
        height: size,
        seed: seed,
        grayscale: grayscale,
        blur: blur,
      );

  /// Returns [count] photo links, each with a different picture: handy for a
  /// gallery or a grid.
  ///
  /// ```dart
  /// final photos = Mockup.image.urls(12, width: 300, height: 300);
  /// ```
  List<String> urls(
    int count, {
    int width = 640,
    int height = 480,
    bool grayscale = false,
    int? blur,
  }) {
    RangeError.checkNotNegative(count, "count");
    return List.generate(
      count,
      (_) => url(
        width: width,
        height: height,
        grayscale: grayscale,
        blur: blur,
      ),
    );
  }

  /// Returns a link to a random profile photo of a person's face.
  ///
  /// Pass [gender] as `"male"` or `"female"` (any letter case, so the
  /// `UserModel.gender` values work too). Leave it out for either.
  ///
  /// ```dart
  /// Mockup.image.avatarUrl(); // "https://randomuser.me/api/portraits/women/37.jpg"
  /// Mockup.image.avatarUrl(gender: user.gender);
  /// ```
  String avatarUrl({String? gender}) {
    final String folder;
    switch (gender?.toLowerCase()) {
      case null:
        folder = mockupRandom.nextBool() ? "men" : "women";
      case "male":
        folder = "men";
      case "female":
        folder = "women";
      default:
        throw ArgumentError.value(
            gender, "gender", "Must be \"male\", \"female\" or null");
    }
    return "https://randomuser.me/api/portraits/$folder/"
        "${mockupRandom.nextInt(100)}.jpg";
  }
}
