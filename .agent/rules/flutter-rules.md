---
trigger: always_on
---

# flutter-rules.md

## Purpose
- defines mandatory rules for all flutter features.
- **notifications feature is the reference** for naming and structure.
- consistency is more important than personal preference.
- Very important thing to write clean and vertical code and trailing comma.
- Widget is used inside List or Wrap, but View is sections and parts of Page and Content.
- New line and comment above widget which is inside list of widget like children of Row, Column, etc..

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

### Screens Grouping
- each screen or flow lives in its own folder.
- examples:
  - notifications
  - notifications_details
  - notification_upsert
- grouping is by **responsibility**, not widget type.

---

### Pages
- entry widgets for screens.
- route targets only.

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
- do not reimplement buttons, cards, inputs, spacing, or typography.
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
  - controllers/providers

rules:
- providers live outside presentation.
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

## Testing Rules

- use_cases must have unit tests.
- controllers should have unit tests.
- critical UI flows should have widget tests.

---

## Do / Dont

### Do
- follow notifications naming exactly
- keep layers clean
- reuse global_widgets
- keep files small and focused

### Dont
- invent new structures
- mix data and UI
- duplicate shared widgets
- bypass providers

---

## Final Rule

> if it does not look and read like **notifications**, it is wrong.