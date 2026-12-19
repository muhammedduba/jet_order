# Jetorder
Monorepo: `mobile/` (Flutter app) and `dashboard/` (Flutter Web; scaffold + design tokens only for now).
UI-only phase: no real APIs. Mock data + fake repositories with simulated delay.

## Read first
- Constitution: `.specify/memory/constitution.md` (rules are binding)
- Design source of truth: `design/<project>/` — read ONLY the files the current task names.

## Commands (run from `mobile/`)
- `flutter pub get` · `dart run slang` · `dart run build_runner build -d`
- `flutter analyze` (must be 0 issues) · `flutter test` · `flutter test --update-goldens`

## Hard rules
- No hardcoded colors, text styles, sizes, strings or asset paths.
- Directional layout only (EdgeInsetsDirectional, AlignmentDirectional).
- Never edit generated files (*.g.dart). Regenerate with the commands above.
- Do NOT call Figma `get_design_context`. Use `design/` files. Only the final
  verification task may call `get_screenshot` (maxDimension 600).
- Tasks tagged [OPUS]: stop and ask the developer to switch model before starting.
- Artifacts in English. Questions/options to the developer: Arabic, technical terms in English in parentheses.