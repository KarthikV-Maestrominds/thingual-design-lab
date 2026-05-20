# Project Files Reference

## Complete File Structure

### Core Theme System (`lib/core/theme/`)

```
app_colors.dart              - 40+ color definitions
app_gradients.dart          - Premium gradient presets
app_spacing.dart            - 7-point spacing scale
app_radius.dart             - Border radius system
app_shadows.dart            - Depth and elevation effects
app_text_styles.dart        - 20+ text style definitions
app_motion.dart             - Animation timings and curves
app_theme.dart              - Material 3 theme configuration
```

### Button Components (`lib/components/buttons/`)

```
primary_button_v2.dart      - Primary CTA button (52px)
secondary_button_v2.dart    - Secondary action button (52px)
ai_action_button_v2.dart    - AI-native circular button (52x52px)
floating_mic_button_v2.dart - Floating voice button (64x64px)
lesson_continue_button_v2.dart - Progression button (54px height)
index.dart                  - Barrel exports
```

### Showcase Screens (`lib/showcase/screens/`)

```
button_gallery_screen.dart       - All buttons with variations
color_showcase_screen.dart       - Color system display
typography_showcase_screen.dart  - Text styles showcase
surface_gallery_screen.dart      - Cards and surfaces
motion_playground_screen.dart    - Animation demonstrations
index.dart                       - Barrel exports
```

### Main App

```
main.dart                   - App entry, navigation, routing
```

### Documentation

```
README.md                   - Quick start guide
DESIGN_SYSTEM.md           - Complete design documentation
IMPLEMENTATION_SUMMARY.md  - Detailed project summary
PROJECT_FILES.md           - This file
```

---

## File Dependencies

### app_theme.dart depends on:

- app_colors.dart
- app_text_styles.dart
- app_shadows.dart
- app_radius.dart

### Button components depend on:

- app_colors.dart
- app_shadows.dart
- app_radius.dart
- app_spacing.dart
- app_motion.dart
- app_text_styles.dart
- (+ app_gradients.dart for specific buttons)

### Showcase screens depend on:

- All core/theme files
- All button components
- (+ Material components)

### main.dart depends on:

- app_theme.dart
- app_colors.dart
- app_text_styles.dart
- app_spacing.dart
- All showcase screens

---

## Import Patterns

### For Using Design Tokens

```dart
// Colors
import '../../core/theme/app_colors.dart';

// Spacing
import '../../core/theme/app_spacing.dart';

// Text styles
import '../../core/theme/app_text_styles.dart';

// All tokens
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_gradients.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/theme/app_radius.dart';
import '../../core/theme/app_shadows.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/theme/app_motion.dart';
```

### For Using Components

```dart
// Individual buttons
import '../../components/buttons/primary_button_v2.dart';

// All buttons
import '../../components/buttons/index.dart';
```

### For Using Showcase Screens

```dart
// Individual screen
import '../../showcase/screens/button_gallery_screen.dart';

// All screens
import '../../showcase/screens/index.dart';
```

---

## Size Breakdown

| Component                       | Lines      | Purpose             |
| ------------------------------- | ---------- | ------------------- |
| app_colors.dart                 | 60         | Color definitions   |
| app_gradients.dart              | 65         | Gradient presets    |
| app_spacing.dart                | 25         | Spacing scale       |
| app_radius.dart                 | 30         | Border radius       |
| app_shadows.dart                | 70         | Depth effects       |
| app_text_styles.dart            | 180        | Typography          |
| app_motion.dart                 | 35         | Animation           |
| app_theme.dart                  | 200        | Theme config        |
| primary_button_v2.dart          | 125        | Button component    |
| secondary_button_v2.dart        | 120        | Button component    |
| ai_action_button_v2.dart        | 100        | Button component    |
| floating_mic_button_v2.dart     | 180        | Button component    |
| lesson_continue_button_v2.dart  | 170        | Button component    |
| button_gallery_screen.dart      | 180        | Showcase screen     |
| color_showcase_screen.dart      | 160        | Showcase screen     |
| typography_showcase_screen.dart | 170        | Showcase screen     |
| surface_gallery_screen.dart     | 200        | Showcase screen     |
| motion_playground_screen.dart   | 180        | Showcase screen     |
| main.dart                       | 100        | App entry           |
| **TOTAL**                       | **~2,100** | **Production code** |

---

## Compilation Status

### ✅ No Errors

All 21 files compile without errors.

### ✅ No Warnings

All files follow Dart linting standards.

### ✅ Properly Structured

- Clean file organization
- Logical dependencies
- Barrel exports for convenience
- No circular dependencies

---

## Quick Navigation

### To View Components

Run the app and navigate to **"Buttons"** tab.

### To See Colors

Run the app and navigate to **"Colors"** tab.

### To Explore Typography

Run the app and navigate to **"Typography"** tab.

### To See Surfaces & Effects

Run the app and navigate to **"Surfaces"** tab.

### To Experiment with Animations

Run the app and navigate to **"Motion"** tab.

---

## Adding to Your Project

### Copy Entire Design System

```bash
cp -r lib/core/theme/ your-app/lib/core/
```

### Copy Components Only

```bash
cp -r lib/components/buttons/ your-app/lib/components/
```

### Copy Everything

```bash
cp -r lib/ your-app/lib_design_lab/
```

---

## Maintenance

### To Update Colors

Edit: `lib/core/theme/app_colors.dart`

### To Update Typography

Edit: `lib/core/theme/app_text_styles.dart`

### To Change Animation Timing

Edit: `lib/core/theme/app_motion.dart`

### To Add a Button Variation

Create new file in: `lib/components/buttons/`

### To Add Showcase Screen

Create new file in: `lib/showcase/screens/`

---

## Integration Checklist

- [ ] Copy `lib/core/theme/` to main app
- [ ] Copy `lib/components/buttons/` to main app
- [ ] Import desired components in main app
- [ ] Update pubspec.yaml with dependencies
- [ ] Test components in your UI
- [ ] Customize colors as needed
- [ ] Extend with additional components

---

## Support Files

### pubspec.yaml

- Configured with flutter_riverpod
- Custom fonts (Outfit, JetBrains Mono)
- Material Design 3 enabled

### analysis_options.yaml

- Flutter linting standards

### Android/iOS/Web/MacOS/Windows

- Platform-specific configurations

---

## Version Info

- **Flutter**: 3.11.1+
- **Dart**: 3.11.1+
- **Material Design**: 3
- **Design Lab Version**: 0.1.0

---

This comprehensive file structure ensures:
✅ Easy maintenance
✅ Clear dependencies
✅ Scalability
✅ Reusability
✅ Professional quality
