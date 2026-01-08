---
trigger: always_on
---

# flutter-rules.md

## Purpose
- defines mandatory rules for all flutter features.
- **notifications feature is the reference** for naming and structure.
- consistency is more important than personal preference.
- very important: write clean and vertical code and always use trailing comma.
- widget is used inside list or wrap, but view is sections and parts of page and content.
- new line and comment above widget which is inside list of widget like children of row, column, etc..

---

## Feature Layers

### application
- contains feature-level services only.
- orchestration and coordination logic.
- must not contain UI or data access.

example:
- notifications_service.dart

---

### core
- feature constants and enums.
- no logic.
- no dependencies on other layers.

example:
- notification_types_enum.dart

---

### data
- implements data access and persistence.
- owns DTOs and local models.
- maps data models into domain entities.

rules:
- data_sources contain local and remote access only.
- models are split into local and remote/response.
- repositories implement domain repository contracts.
- data must not depend on presentation.

---

### domain
- pure business layer.
- framework-agnostic.
- no flutter imports.

rules:
- entities represent business concepts.
- repositories are contracts only.
- use_cases contain a single business action.
- domain must not depend on data or presentation.

---

## Presentation Layer (Notifications Standard)

presentation is written exactly like the notifications feature.

### Responsibilities
- renders UI
- handles user interaction
- forwards intent to providers/use cases
- **never contains business logic**

---

### Naming
- all files are prefixed with the feature name.
- plural features stay plural (notifications).
- singular entities stay singular (notification).
- snake_case everywhere.

---

### Pages Grouping
- each screen or flow lives in its own folder.
- examples:
  - notifications
  - notifications_details
  - notification_upsert
- grouping is by **responsibility**, not widget type.

---

### Content
- Real content of page.
- Page only AppBasePage and content inside it and AppBar according to feature.

rules:
- composition only
- no logic
- no state mutation

naming:
- <feature>_<screen>_page.dart

---

### Controllers
- UI coordinators.
- connect UI with providers and use cases.

rules:
- may read providers
- may call use cases
- must not access repositories or data sources

naming:
- <feature>_<screen>_controller.dart

---

## Providers

### Purpose
- controller_provider.
- widget_index_provider.

rules:
- providers related to presentation.
- like controller providers and widget index provider.

naming:
- <feature>_<thing>_provider.dart

---

### UI State
- immutable state used only for rendering.

rules:
- presentation-friendly only
- no DTOs
- entities allowed only if already UI-shaped

naming:
- <feature>_<screen>_ui_state.dart

---

### Views
- But it is inside 'widgets' directory too.
- medium-sized UI sections.
- reusable inside the same screen.

rules:
- no business logic
- no side effects
- receives state and callbacks only

naming:
- <feature>_<thing>_view.dart

---

### Widgets
- small UI building blocks.
- feature-specific only.

rules:
- must stay dumb
- reusable UI across features goes to global_widgets
- do not duplicate shared widgets locally

naming:
- <feature>_<thing>_widget.dart

---

## global_widgets (Mandatory)

- all shared UI components live here.
- presentation layer **must use global_widgets** when available.
- do not reimplement buttons, cards, inputs, spacing, typography, tokens, or extensions.
- global_widgets:
  - UI-only
  - no business logic
  - no feature dependencies

---

## Providers

### Purpose
- dependency wiring and exposure.
- used by presentation to access:
  - services
  - repositories
  - use cases
  - data sources

rules:
- providers live outside presentation except 'privoders related to presentation'.
- presentation may read providers.
- providers must not import presentation.

naming:
- <feature>_<thing>_provider.dart

---

## Import Rules

presentation may import:
- global_widgets/**
- <feature>/domain/**
- <feature>/application/**
- <feature>/providers/**

presentation must NOT import:
- <feature>/data/**
- other features/**
- infrastructure code

global_widgets must NOT import:
- any feature

---

## Dependencies
- every feature depends on:
  - global_widgets
- no other feature-to-feature dependency is allowed.

---

## UI Tokens And Magic Numbers (Mandatory)

### No magic numbers in presentation
presentation must NOT use fixed numbers for:
- padding, margin, spacing, radius, elevation
- widths, heights, icon sizes
- opacity and alpha values
- animation durations

rules:
- use `global_widgets` tokens and helpers first.
- if a value is feature-specific and cannot be global, define it in `<feature>/core/` as tokens only.
- never repeat raw numbers across widgets.

examples:
- use `AppContainerWidget`, `AppTextWidget`, `AppIconWidget` from global_widgets.
- feature-only: `<feature>/core/<feature>_dimensions.dart`

---

## Opacity Rules (Mandatory)

### Do not use native opacity helpers in features
presentation must NOT use:
- `color.withOpacity(x)`
- `Color.fromRGBO(..., opacity)`
- hard-coded alpha values

presentation MUST use:
- `colorScheme.<role>.applyOpacity(value: AppConstants.opacity_XX)`

rules:
- opacity values come only from `AppConstants` (global_widgets).
- opacity application is done only via a shared extension in global_widgets:
  - `ColorOpacityExtension.applyOpacity({ required double value })`

example:
- `colorScheme.onSurface.applyOpacity(value: AppConstants.opacity_05)`

---

## Layout And Responsiveness

rules:
- avoid fixed widths/heights when layout should adapt.
- use `LayoutBuilder` and constraints to derive columns, spacing, and breakpoints.
- use global widgets for spacing and padding.

---

## Code Style (Mandatory)

### Vertical code
rules:
- one parameter per line.
- trailing comma always.
- keep files small and focused.
- avoid nested complexity, extract widgets into views/widgets.

### List children formatting
rules:
- any widget inside `children: []` must have:
  - a blank line before it (unless first)
  - a comment above it

example:
```dart
Column(
  children: [
    // Header
    HeaderWidget(),

    // Content
    ContentWidget(),
  ],
)