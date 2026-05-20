# thingual_ui

Reusable Thingual UI components (theme tokens + buttons + built-in brand fonts).

## Install

### Local path (recommended during development)

In your consuming app’s `pubspec.yaml`:

```yaml
dependencies:
  thingual_ui:
    path: ../thingual_design_lab/packages/thingual_ui
```

### Git dependency (share across repos)

```yaml
dependencies:
  thingual_ui:
    git:
      url: https://github.com/<org>/<repo>.git
      path: thingual_design_lab/packages/thingual_ui
      ref: <branch-or-tag>
```

Then run `flutter pub get`.

## Import (single import)

```dart
import 'package:thingual_ui/thingual_ui.dart';
```

## Usage

### Buttons

```dart
PrimaryButton(
  label: 'Continue',
  onPressed: () {},
);

SecondaryButton(
  label: 'Not now',
  onPressed: () {},
);

FloatingMicButton(
  onPressed: () {},
);

LessonContinueButton(
  label: 'Next lesson',
  progress: 0.4,
  onPressed: () {},
);
```

### Tokens

```dart
final cta = AppColors.deepIndigo;
```

### Fonts

This package bundles and registers these font families:
- `Outfit`
- `JetBrainsMono`

Components in this package use `AppTextStyles` (which references these families).

## Public API

Everything is exported from `package:thingual_ui/thingual_ui.dart`:
- Buttons: `PrimaryButton`, `SecondaryButton`, `FloatingMicButton`, `LessonContinueButton`, `AIActionButton`
- Theme/tokens: `AppColors`, `AppGradients`, `AppShadows`, `AppSpacing`, `AppMotion`, `AppRadius`, `AppTextStyles`, `AppTheme`
