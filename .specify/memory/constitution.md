<!--
Sync Impact Report
- Version change: (template, unversioned) → 1.0.0
- Modified principles: all template placeholders replaced (initial ratification)
  - [PRINCIPLE_1_NAME] → I. Feature-First MVC Architecture
  - [PRINCIPLE_2_NAME] → II. Design Fidelity (No Hardcoded Values)
  - [PRINCIPLE_3_NAME] → III. Reuse by Default
  - [PRINCIPLE_4_NAME] → IV. Predictable State & Mock Data
  - [PRINCIPLE_5_NAME] → V. Internationalization & RTL
- Added principles: VI. Theming Ready for Dark Mode, VII. Quality Gates,
  VIII. Cost-Aware Agent Workflow, IX. Scope Isolation & Communication
- Added sections: Technology Stack & Constraints, Development Workflow,
  Governance (with Change Log)
- Removed sections: none
- Templates (not modified by this command; they read the constitution at runtime):
  - .specify/templates/plan-template.md — has Constitution Check + Complexity Tracking
    sections that the Development Workflow rules rely on ✅
  - .specify/templates/spec-template.md, tasks-template.md — not changed; [OPUS] tags and
    golden-test tasks are conventions defined in this constitution
- Deferred TODOs: none
-->

# Jetorder Constitution

Jetorder is a monorepo containing two Flutter projects: `mobile/` (Android + iOS, portrait
only) and `dashboard/` (Flutter Web, planned for later). The current scope is pixel-faithful UI
implemented from Figma with no backend: all data comes from mock sources through fake
repositories.

## Core Principles

### I. Feature-First MVC Architecture

All application code MUST live under `lib/app/` using this layout:

- `config/` — `animations/`, `constants/` (`app_assets`, `app_constants`, `app_dimensions`,
  `app_hero_tags`), `enums/`, `extensions/`, `i18n/`, `layouts/`, `storage/`, `themes/`
  (`app_colors`, `app_text_style`, `app_theme`), `utils/`.
- `core/` — `bloc/` (`app_bloc_observer` plus one folder per app-level bloc: `theme/`,
  `locale/`, `network/`, each with its state file beside it), `dependencies/` (get_it),
  `services/`.
- `features/<feature>/` — `model/`, `view/`, `controller/`; a controller is a Cubit/Bloc plus
  its state.
- `routes/` — `app_routes.dart` (route names and paths) and `app_pages.dart` (GoRouter
  configuration).

`lib/app.dart` MUST contain the `MaterialApp.router`; `lib/main.dart` MUST contain bootstrap
only (bindings, storage init, dependency registration, `runApp`). Views MUST contain no logic
beyond UI composition; data MUST flow Model → Controller → View, never the reverse and never
View → Model directly. New top-level folders MUST NOT be added without a constitution
amendment.

**Rationale**: A single predictable layout lets any contributor or agent locate code without
searching, and keeps features independently removable.

### II. Design Fidelity (No Hardcoded Values)

`design/mobile/` (`tokens.md`, `components.md`, `navigation.md`, `screens/*.md`) is the source
of truth for the mobile UI; `design/dashboard/` will play the same role for the dashboard.
Code MUST NOT hardcode colors, text styles, sizes, spacing, radii, strings, asset paths,
durations or hero tags. It MUST use, respectively:

- `AppColors`, `AppTextStyle`, `AppDimensions` (with flutter_screenutil `.w/.h/.r/.sp`,
  `designSize` 390×844);
- slang `t.` for every user-facing string;
- `AppAssets` for asset paths, `AppConstants` for durations and other constants,
  `AppHeroTags` for hero tags.

When a design value is missing from the tokens, it MUST be added to the matching token class
(and to `design/` if the design file is incomplete) before it is used.

**Rationale**: Centralised tokens are what make pixel fidelity, theming and later design
changes cheap.

### III. Reuse by Default

- Every animation MUST live in its own file under `config/animations/`, MUST be generic and
  parameterized (duration, curve, child, controller hooks), MUST NOT depend on any feature,
  and MUST carry a doc comment with a usage example so it can be copied into other projects.
- Any widget used by two or more features MUST live in `config/layouts/<group>/`.
- Loading, empty and failure UIs MUST use `app_loading_layout`, `app_empty_data_layout` and
  `app_failure_layout`, rendered through a generic `AppStateBuilder` driven by the state's
  status. Features MUST NOT build their own versions of these states.

**Rationale**: Shared building blocks keep the UI consistent and avoid re-implementing the
same widget per screen.

### IV. Predictable State & Mock Data

- Controllers MUST use Cubit by default; Bloc is allowed only when the feature has distinct
  user events that benefit from event modelling.
- Every state MUST extend `Equatable` and carry a status enum with at least `initial`,
  `loading`, `success`, `empty`, `failure`.
- Fake repositories in `features/<feature>/model/` MUST return mock data through the shared
  `MockDelay` utility so every screen exhibits realistic loading, empty and failure states.
- Every cubit/bloc MUST be registered in get_it (`core/dependencies/`). App-level blocs
  (theme, locale, network) MUST be provided at the root of the widget tree.

**Rationale**: Uniform states make `AppStateBuilder` and golden tests work everywhere, and a
fake repository can later be swapped for a real one without touching controllers or views.

### V. Internationalization & RTL

- Localization MUST use slang with `ar` and `en`; the fallback locale is `en`; the device
  locale MUST be used on first launch when supported.
- All user-facing text MUST go through `t.`.
- Layout MUST use directional APIs only: `EdgeInsetsDirectional`, `AlignmentDirectional`,
  `start`/`end`. `EdgeInsets.only(left/right)`, `Alignment.centerLeft` and similar
  non-directional APIs MUST NOT be used.
- Prices MUST be formatted as JOD through a single extension in `config/extensions/` built on
  intl with Jordan locale rules. No other code may format currency.

**Rationale**: Arabic is a primary language; RTL correctness must be structural, not patched
per screen.

### VI. Theming Ready for Dark Mode

Only a light theme ships now. The theme structure MUST allow adding dark mode by supplying a
second palette without editing widgets: `ThemeData` MUST be built from `AppColors` plus a
`ThemeExtension`, and widgets MUST read colors through the theme or that extension. Theme mode
and locale MUST be persisted through the `AppStorage` wrapper (shared_preferences); no other
code may access shared_preferences directly.

**Rationale**: Dark mode becomes a data change instead of a widget-by-widget refactor.

### VII. Quality Gates

- `very_good_analysis` MUST report zero issues (`flutter analyze`).
- Every screen MUST have one golden test (alchemist) covering `ar` and `en`; every shared
  component in `config/layouts/` MUST have one golden test.
- Widget files SHOULD stay under 250 lines; larger views SHOULD be split into
  `view/widgets/`.

**Rationale**: Goldens are the objective check of pixel fidelity and RTL; zero-issue analysis
keeps the codebase uniform.

### VIII. Cost-Aware Agent Workflow

- A task MUST read only the `design/` files it references.
- The Figma MCP `get_design_context` call is forbidden once the Design Digest (the one-time
  extraction of Figma into `design/`) exists for a project. Only the final verification task of
  a spec MAY call `get_screenshot`, with `maxDimension` 600, and only for the frames that spec
  implemented.
- Tasks that require advanced animation MUST be tagged `[OPUS]`; the agent MUST stop before an
  `[OPUS]` task and ask the developer to switch model.
- Generated files (`*.g.dart`, slang output, etc.) MUST be produced by their commands, never
  written or edited by hand.

**Rationale**: Token and tool usage are real costs; bounded reads and explicit model hand-offs
keep work predictable.

### IX. Scope Isolation & Communication

- Each spec MUST be named `mobile-*` or `dashboard-*` and MUST change files in one project
  only, plus that project's `design/` folder and `specs/`.
- All artifacts (specs, plans, tasks, code, comments, commit messages) MUST be written in
  English.
- When the agent asks the developer a question or offers options, it MUST write in Arabic and
  keep each technical term in English in parentheses, e.g. حالة التحميل (loading state).

**Rationale**: Single-project specs keep changes reviewable; the language split serves both the
codebase and the developer.

## Technology Stack & Constraints

- Flutter (stable) for both projects; `mobile/` targets Android and iOS, portrait orientation
  only; `dashboard/` targets Flutter Web and is out of scope until its first `dashboard-*` spec.
- State: flutter_bloc + equatable. DI: get_it. Routing: go_router. Sizing: flutter_screenutil.
- i18n: slang (+ build_runner). Formatting: intl. Persistence: shared_preferences behind
  `AppStorage`.
- Lints: very_good_analysis. Golden tests: alchemist.
- No real network APIs, authentication backends or analytics in the current phase; all data
  comes from fake repositories.

## Development Workflow

- Commands run from the project folder (e.g. `mobile/`): `flutter pub get`, `dart run slang`,
  `dart run build_runner build -d`, `flutter analyze`, `flutter test`,
  `flutter test --update-goldens`.
- A task is complete only when `flutter analyze` reports zero issues and `flutter test`
  passes, including the goldens the task added or changed.
- Golden updates MUST be intentional and reviewed; they MUST NOT be regenerated to silence an
  unexplained diff.
- Every `/speckit-plan` MUST pass a Constitution Check against these principles; any violation
  MUST be listed with justification in the plan's Complexity Tracking table.

## Governance

This constitution supersedes all other practices, including `CLAUDE.md`, which MUST stay
consistent with it. Every spec, plan, task list and review MUST verify compliance.

- **Amendments**: proposed in writing, applied via `/speckit-constitution`, and recorded in the
  Change Log below. Every amendment MUST bump the version.
- **Versioning** (semantic): MAJOR for removing or redefining a principle in a backward-
  incompatible way; MINOR for adding a principle/section or materially expanding guidance;
  PATCH for clarifications and wording fixes.
- **Compliance review**: reviewers MUST reject changes that violate a MUST rule unless the
  violation is justified in the relevant plan's Complexity Tracking table and approved by the
  developer.

### Change Log

- **1.0.0** (2026-12-17): Initial ratification — principles I–IX, Technology Stack &
  Constraints, Development Workflow, Governance.

**Version**: 1.0.0 | **Ratified**: 2026-12-17 | **Last Amended**: 2026-12-17
