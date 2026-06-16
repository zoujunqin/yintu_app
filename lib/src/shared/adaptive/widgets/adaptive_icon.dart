import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:spring_slumber_app/src/shared/adaptive/adaptive_platform.dart';

/// Platform-aware icon.
///
/// - iOS / iPadOS → [CupertinoIcons] (where a mapping exists), otherwise the
///   original Material [Icons] glyph (the Material font is shipped with
///   Flutter and renders correctly on all platforms).
/// - Android / HarmonyOS → original Material [Icons] glyph.
///
/// The constructor mirrors [Icon] so call-sites can be migrated with a
/// drop-in replacement of the widget class.
class AdaptiveIcon extends StatelessWidget {
  const AdaptiveIcon(
    this.icon, {
    super.key,
    this.size,
    this.color,
    this.semanticLabel,
    this.textDirection,
    this.applyTextScaling = false,
    this.blendMode,
    this.fill,
    this.weight,
    this.grade,
    this.opticalSize,
    this.shadows,
  }) : _cupertinoIcon = null;

  /// Cupertino-only constructor. Use when an icon is platform-agnostic but
  /// you want to lock it to the Cupertino glyph.
  const AdaptiveIcon.cupertino(
    IconData cupertinoIcon, {
    super.key,
    this.size,
    this.color,
    this.semanticLabel,
    this.textDirection,
    this.applyTextScaling = false,
    this.blendMode,
    this.fill,
    this.weight,
    this.grade,
    this.opticalSize,
    this.shadows,
  }) : icon = null,
       _cupertinoIcon = cupertinoIcon;

  /// Material-only constructor. Use when an icon should always be the
  /// Material glyph regardless of platform.
  const AdaptiveIcon.material(
    this.icon, {
    super.key,
    this.size,
    this.color,
    this.semanticLabel,
    this.textDirection,
    this.applyTextScaling = false,
    this.blendMode,
    this.fill,
    this.weight,
    this.grade,
    this.opticalSize,
    this.shadows,
  }) : _cupertinoIcon = null;

  final IconData? icon;
  final IconData? _cupertinoIcon;
  final double? size;
  final Color? color;
  final String? semanticLabel;
  final TextDirection? textDirection;
  final bool applyTextScaling;
  final BlendMode? blendMode;
  final double? fill;
  final double? weight;
  final double? grade;
  final double? opticalSize;
  final List<Shadow>? shadows;

  static final Map<IconData, IconData> _materialToCupertino =
      <IconData, IconData>{
        Icons.add: CupertinoIcons.add,
        Icons.add_circle: CupertinoIcons.add_circled_solid,
        Icons.add_circle_outline: CupertinoIcons.add_circled,
        Icons.arrow_back: CupertinoIcons.back,
        Icons.arrow_back_ios: CupertinoIcons.back,
        Icons.arrow_back_ios_new: CupertinoIcons.back,
        Icons.arrow_forward_ios: CupertinoIcons.forward,
        Icons.bookmark: CupertinoIcons.bookmark_fill,
        Icons.bookmark_border: CupertinoIcons.bookmark,
        Icons.camera_alt: CupertinoIcons.camera,
        Icons.camera_alt_outlined: CupertinoIcons.camera,
        Icons.check: CupertinoIcons.check_mark,
        Icons.check_circle: CupertinoIcons.check_mark_circled_solid,
        Icons.check_circle_outline: CupertinoIcons.check_mark_circled,
        Icons.chevron_left: CupertinoIcons.chevron_left,
        Icons.chevron_right: CupertinoIcons.chevron_right,
        Icons.close: CupertinoIcons.clear,
        Icons.delete: CupertinoIcons.delete,
        Icons.delete_outline: CupertinoIcons.delete,
        Icons.done: CupertinoIcons.check_mark,
        Icons.done_all: CupertinoIcons.check_mark_circled,
        Icons.edit: CupertinoIcons.pencil,
        Icons.email: CupertinoIcons.mail,
        Icons.email_outlined: CupertinoIcons.mail,
        Icons.emoji_emotions_outlined: CupertinoIcons.smiley,
        Icons.emoji_emotions: CupertinoIcons.smiley_fill,
        Icons.explore: CupertinoIcons.compass_fill,
        Icons.explore_outlined: CupertinoIcons.compass,
        Icons.favorite: CupertinoIcons.heart_fill,
        Icons.favorite_border: CupertinoIcons.heart,
        Icons.home: CupertinoIcons.house_fill,
        Icons.home_outlined: CupertinoIcons.house,
        Icons.info: CupertinoIcons.info,
        Icons.info_outline: CupertinoIcons.info,
        Icons.inbox: CupertinoIcons.tray_fill,
        Icons.inbox_outlined: CupertinoIcons.tray,
        Icons.list: CupertinoIcons.list_bullet,
        Icons.location_on: CupertinoIcons.location_solid,
        Icons.location_on_outlined: CupertinoIcons.location,
        Icons.location_off: CupertinoIcons.location_slash,
        Icons.lock: CupertinoIcons.lock_fill,
        Icons.lock_outline: CupertinoIcons.lock,
        Icons.menu: CupertinoIcons.line_horizontal_3,
        Icons.more_horiz: CupertinoIcons.ellipsis,
        Icons.more_vert: CupertinoIcons.ellipsis_vertical,
        Icons.notifications: CupertinoIcons.bell_fill,
        Icons.notifications_none: CupertinoIcons.bell,
        Icons.people: CupertinoIcons.person_2_fill,
        Icons.people_outline: CupertinoIcons.person_2,
        Icons.person: CupertinoIcons.person_fill,
        Icons.person_outline: CupertinoIcons.person,
        Icons.phone: CupertinoIcons.phone_fill,
        Icons.phone_android: CupertinoIcons.phone,
        Icons.phone_iphone: CupertinoIcons.phone,
        Icons.photo_camera: CupertinoIcons.camera,
        Icons.play_arrow: CupertinoIcons.play_arrow_solid,
        Icons.play_arrow_outlined: CupertinoIcons.play_arrow,
        Icons.refresh: CupertinoIcons.refresh,
        Icons.search: CupertinoIcons.search,
        Icons.send: CupertinoIcons.paperplane,
        Icons.send_rounded: CupertinoIcons.paperplane_fill,
        Icons.settings: CupertinoIcons.settings_solid,
        Icons.settings_outlined: CupertinoIcons.settings,
        Icons.share: CupertinoIcons.share,
        Icons.shopping_cart: CupertinoIcons.cart_fill,
        Icons.shopping_cart_outlined: CupertinoIcons.cart,
        Icons.star: CupertinoIcons.star_fill,
        Icons.star_border: CupertinoIcons.star,
        Icons.thumb_up: CupertinoIcons.hand_thumbsup_fill,
        Icons.thumb_up_outlined: CupertinoIcons.hand_thumbsup,
        Icons.warning: CupertinoIcons.exclamationmark_triangle_fill,
        Icons.warning_amber: CupertinoIcons.exclamationmark_triangle,
      };

  @override
  Widget build(BuildContext context) {
    final platform = currentAdaptivePlatform();
    final useCupertino = platform.isApple && _cupertinoIcon != null;
    final fromMaterialMap =
        !useCupertino &&
        platform.isApple &&
        icon != null &&
        _materialToCupertino.containsKey(icon);

    final IconData? data = useCupertino
        ? _cupertinoIcon
        : fromMaterialMap
        ? _materialToCupertino[icon]
        : icon;

    if (data == null) {
      return const SizedBox.shrink();
    }

    if (useCupertino || fromMaterialMap) {
      return Icon(
        data,
        size: size,
        color: color,
        semanticLabel: semanticLabel,
        textDirection: textDirection,
        applyTextScaling: applyTextScaling,
        blendMode: blendMode,
        fill: fill,
        weight: weight,
        grade: grade,
        opticalSize: opticalSize,
        shadows: shadows,
      );
    }

    return Icon(
      icon!,
      size: size,
      color: color,
      semanticLabel: semanticLabel,
      textDirection: textDirection,
      applyTextScaling: applyTextScaling,
      blendMode: blendMode,
      fill: fill,
      weight: weight,
      grade: grade,
      opticalSize: opticalSize,
      shadows: shadows,
    );
  }
}
