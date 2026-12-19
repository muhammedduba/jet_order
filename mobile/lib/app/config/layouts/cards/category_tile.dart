import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:jet_order/app/config/animations/tilt_press.dart';
import 'package:jet_order/app/config/constants/app_hero_tags.dart';
import 'package:jet_order/app/config/layouts/cards/jet_card.dart';
import 'package:jet_order/app/config/layouts/media/app_svg.dart';
import 'package:jet_order/app/config/themes/app_text_style.dart';
import 'package:material_ui/material_ui.dart';

/// The four sizes of Figma `what_want_variation`.
enum CategoryTileSize {
  /// 350x115, the Food banner.
  wide,

  /// 166x165, Groceries.
  tall,

  /// 166x75, Mobile and Clothes.
  short,

  /// 103x107, Flowers, Perfumes, Toys.
  small,
}

/// A Home category tile that tilts toward the finger when pressed. The
/// illustration flies into the category page.
class CategoryTile extends StatelessWidget {
  /// Creates the tile.
  const CategoryTile({required this.id, required this.title, required this.vector, required this.size, super.key, this.subtitle, this.onTap});

  /// Category id, used for the hero.
  final String id;

  /// Title.
  final String title;

  /// Subtitle.
  final String? subtitle;

  /// Illustration asset.
  final String vector;

  /// Tile size.
  final CategoryTileSize size;

  /// Tap callback.
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final (h, art, big) = switch (size) {
      CategoryTileSize.wide => (115.h, 80.r, true),
      CategoryTileSize.tall => (165.h, 68.r, true),
      CategoryTileSize.short => (75.h, 51.r, false),
      CategoryTileSize.small => (107.h, 55.r, false),
    };
    final titleStyle = (big ? AppTextStyle.h3 : AppTextStyle.h4).copyWith(height: 1);
    final subStyle = big ? AppTextStyle.subtitle2 : AppTextStyle.caption;
    final illustration = Hero(
      tag: AppHeroTags.category(id),
      child: AppSvg(vector, size: art),
    );
    return TiltPress(
      onTap: onTap,
      child: JetCard(
        height: h,
        padding: EdgeInsetsDirectional.fromSTEB(15.w, 10.h, 10.w, 10.h),
        child: switch (size) {
          CategoryTileSize.wide || CategoryTileSize.short => Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: titleStyle),
                    SizedBox(height: 4.h),
                    if (subtitle != null) Text(subtitle!, style: subStyle, maxLines: 2),
                  ],
                ),
              ),
              Padding(
                padding: EdgeInsetsDirectional.only(top: big ? 10.h : 1.h),
                child: illustration,
              ),
            ],
          ),
          CategoryTileSize.tall || CategoryTileSize.small => Stack(
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: titleStyle),
                  SizedBox(height: 4.h),
                  if (subtitle != null) Text(subtitle!, style: subStyle, maxLines: 2),
                ],
              ),
              PositionedDirectional(bottom: 0, end: 0, child: illustration),
            ],
          ),
        },
      ),
    );
  }
}
