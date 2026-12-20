# jet_order_dashboard

Flutter Web dashboard for Jetorder. For now it holds only the project scaffold and the
design tokens pulled from the Figma file "JetOrder Dashboard":

- `lib/app/config/themes/` — `AppColors`, `AppColorsExtension`, `AppTextStyle`, `AppShadows`, `AppTheme`
- `lib/app/config/constants/` — `AppAssets` (icons, vectors, font families), `AppDimensions`
- `assets/icons/`, `assets/vectors/`, `assets/fonts/` (Cairo + Tajawal, SIL OFL)
- Token reference: `../design/dashboard/tokens.md`, icon list: `../design/dashboard/icons.md`

Design size for flutter_screenutil: 1280×832 (Figma "Desktop" frame).

## Screens

Every frame of the dashboard Figma file is drawn from `assets/screens/<slug>.json`
by `lib/app/config/figma` (canvas, live components, charts). Each screen has its
own folder under `lib/app/features/<slug>/view`, pages open inside the sidebar
shell and modals grow out of the button that opened them.

- Run: `flutter run -d chrome`
- Visual check: `flutter test test/preview --dart-define=PREVIEW=true --update-goldens`
  (PNGs in `test/preview/out/`)
- How the JSON files were made: `tool/figma_export/README.md`
