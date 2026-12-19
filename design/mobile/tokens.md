# JetOrder Mobile: design tokens

Source: Figma file "Jetorder/Mobile App (Copy)", page "🎨 Flutter Styles" (generated 2026-12-19).
Code: `lib/app/config/themes/` and `lib/app/config/constants/`.

## Colors: palette (Figma collection `Colors`)

| Token | Hex | Figma style |
|---|---|---|
| `AppColors.darkblue` | `#36365B` | Darkblue [Primary] |
| `AppColors.yellow` | `#FBE822` | Yellow [Primary] |
| `AppColors.orange` | `#FF6700` | Orange [Primary] |
| `AppColors.orangeLight` | `#FF9D00` | Orange |
| `AppColors.pink` | `#EF227F` | Pink [Primary] |
| `AppColors.pinkDark` | `#BA1E6C` | Pink |
| `AppColors.green` | `#51CC23` | Green [Primary] |
| `AppColors.greenDark` | `#3D9618` | Green |
| `AppColors.lightblue` | `#38A1D6` | Lightblue [Primary] |
| `AppColors.lightblueLight` | `#67C4E8` | Lightblue |
| `AppColors.white` | `#FFFFFF` | White |
| `AppColors.gray` | `#BABABA` | Gray |
| `AppColors.offwhite` | `#D9D9D9` | Offwhite |
| `AppColors.whitegray` | `#F7F7F7` | whitegray |
| `AppColors.red` | `#FF2626` | red |
| `AppColors.lightgray` | `#EFEFEF` | #EFEFEF |
| `AppColors.yellowSheet` | `#FFEA11` | (colour sheet, used in illustrations) |
| `AppColors.black` | `#000000` | (no style, status bar and overlays) |

## Colors: semantic (Figma collection `Theme`, mode Light)

| Token | Alias | Hex |
|---|---|---|
| `primary` | `pink` | `#EF227F` |
| `onPrimary` | `white` | `#FFFFFF` |
| `primaryDark` | `pinkDark` | `#BA1E6C` |
| `secondary` | `darkblue` | `#36365B` |
| `onSecondary` | `white` | `#FFFFFF` |
| `tertiary` | `orange` | `#FF6700` |
| `tertiaryLight` | `orangeLight` | `#FF9D00` |
| `onTertiary` | `white` | `#FFFFFF` |
| `background` | `whitegray` | `#F7F7F7` |
| `surface` | `white` | `#FFFFFF` |
| `surfaceVariant` | `lightgray` | `#EFEFEF` |
| `onSurface` | `darkblue` | `#36365B` |
| `onSurfaceMuted` | `gray` | `#BABABA` |
| `outline` | `offwhite` | `#D9D9D9` |
| `error` | `red` | `#FF2626` |
| `onError` | `white` | `#FFFFFF` |
| `success` | `green` | `#51CC23` |
| `successDark` | `greenDark` | `#3D9618` |
| `warning` | `yellow` | `#FBE822` |
| `onWarning` | `darkblue` | `#36365B` |
| `info` | `lightblue` | `#38A1D6` |
| `infoLight` | `lightblueLight` | `#67C4E8` |
| `shadow` | `black` | `#000000` |

## Typography (Figma text styles `Flutter/*`, collection `Typography`)

Design fonts: Symbio AR+LT (headings) and DIN Next LT W23 (body), both paid. The app uses the free Cairo and Tajawal (SIL OFL), bundled in `assets/fonts/`.

| Token | Figma style | Font | Weight | Size | Line height |
|---|---|---|---|---|---|
| `AppTextStyle.h1` | H1 | Cairo | 900 | 36 | 90% |
| `AppTextStyle.h2` | H2 | Cairo | 900 | 32 | 130% |
| `AppTextStyle.h3` | H3 | Cairo | 900 | 24 | 100% |
| `AppTextStyle.h4` | H4 | Cairo | 900 | 18 | 80% |
| `AppTextStyle.h5` | H5 | Cairo | 900 | 12 | 130% |
| `AppTextStyle.body` | Body | Tajawal | 400 | 14 | 130% |
| `AppTextStyle.subtitle1` | Subtitle 1 | Tajawal | 400 | 14 | 120% |
| `AppTextStyle.subtitle2` | Subtitle 2 | Tajawal | 400 | 12 | 120% |
| `AppTextStyle.button` | Button | Tajawal | 700 | 12 | 120% |
| `AppTextStyle.caption` | Caption | Tajawal | 400 | 10 | 120% |
| `AppTextStyle.overline` | Overline | Tajawal | 500 | 10 | 120% |
| `AppTextStyle.link` | Link | Tajawal | 400 | 14 | 120% |
| `AppTextStyle.subtitle1Bold` | Subtitle 1 Bold | Tajawal | 700 | 14 | 120% |
| `AppTextStyle.subtitle2Bold` | Subtitle 2 bold | Tajawal | 700 | 12 | 120% |
| `AppTextStyle.buttonSmall` | Button smal | Tajawal | 700 | 12 | 120% |

## Shadows

| Token | Figma effect | Value |
|---|---|---|
| `AppShadows.card` | Shadow | black 10%, x 0, y 4, blur 10, spread 2 |
| `AppShadows.orange` | orange shadow | orange 10%, x 0, y 4, blur 10, spread 2 |

## Radii and spacing

Radii: `radiusXs` 3, `radiusSm` 5, `radiusMd` 8, `radiusButton` 10, `radiusLg` 14, `radiusXl` 20, `radiusXxl` 25.
Spacing: `spaceXxs` 3, `spaceXs` 5, `spaceSm` 10, `spaceMd` 15, `spaceLg` 20.
