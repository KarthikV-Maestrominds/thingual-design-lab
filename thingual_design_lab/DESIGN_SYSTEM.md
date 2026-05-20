# Thingual Design Lab

A premium, production-quality component showcase and design system for **Thingual**, an AI-powered language learning application.

## Overview

This is NOT the main application. This is an **internal design system foundation** and **component playground** built with Flutter. It serves as:

- 🎨 **Component Showcase** - Demonstrates all available UI components
- 🔧 **Design System** - Centralized design tokens and theme configuration
- 🎯 **Development Playground** - Space to experiment with animations and interactions
- 📚 **Reference Implementation** - Best practices for building premium UIs

## Design Philosophy

The Thingual Design Lab embodies:

- **Premium** - Every detail polished, no compromises
- **Modern** - Inspired by OpenAI, Linear, Arc Browser
- **Intelligent** - AI-native feeling interactions
- **Intentional** - No unnecessary animations or design elements
- **Accessible** - Clean, readable, keyboard-friendly
- **Scalable** - Reusable components and consistent tokens

## Tech Stack

```
Flutter + Riverpod + Material 3
```

- **Flutter**: Cross-platform UI framework
- **Riverpod**: State management (ready for future use)
- **Material 3**: Material Design foundation
- **Custom Animations**: Smooth, cinematic transitions
- **Design Tokens**: Centralized design system

## Project Structure

```
lib/
├── core/
│   └── theme/
│       ├── app_colors.dart         # Color palette
│       ├── app_gradients.dart      # Gradient definitions
│       ├── app_spacing.dart        # Spacing scale
│       ├── app_radius.dart         # Border radius system
│       ├── app_shadows.dart        # Depth & elevation
│       ├── app_text_styles.dart    # Typography system
│       ├── app_motion.dart         # Animation timings & curves
│       └── app_theme.dart          # Material 3 theme config
│
├── components/
│   └── buttons/
│       ├── primary_button_v2.dart        # Primary CTA button
│       ├── secondary_button_v2.dart      # Secondary button
│       ├── ai_action_button_v2.dart      # AI-native button
│       ├── floating_mic_button_v2.dart   # Mic recording button
│       ├── lesson_continue_button_v2.dart# Progression button
│       └── index.dart                     # Barrel export
│
├── showcase/
│   └── screens/
│       ├── button_gallery_screen.dart     # Button showcase
│       ├── color_showcase_screen.dart     # Color system
│       ├── typography_showcase_screen.dart# Text styles
│       ├── surface_gallery_screen.dart    # Cards & surfaces
│       ├── motion_playground_screen.dart  # Animation demos
│       └── index.dart                     # Barrel export
│
└── main.dart                       # App entry & navigation
```

## Color System

### Primary Brand Colors

- **Deep Indigo** `#4338CA` - Primary brand color
- **Vivid Cyan** `#06B6D4` - Accent & highlights
- **Amber** `#F59E0B` - Warmth & secondary accents

### Neutral Scale

- **Ink** `#0F172A` - Dark background
- **Cloud** `#F8FAFC` - Light surface
- **Slate** (950-50) - Full grayscale for depth

### Semantic Colors

- **Success** `#10B981` - Green for positive actions
- **Warning** `#F59E0B` - Amber for attention
- **Error** `#EF4444` - Red for destructive actions
- **Info** `#3B82F6` - Blue for information

## Typography

**Primary Font**: Outfit (300-700 weight)

- Display Styles (28px-48px)
- Heading Styles (16px-24px)
- Body Styles (12px-16px)
- Label Styles (11px-14px)

**Monospace Font**: JetBrains Mono

- Technical labels and code
- Consistent 1.5 line height
- Available in 4px and 12px

## Spacing System

Based on 4px base unit:

```dart
xs  = 4px
sm  = 8px
md  = 12px
lg  = 16px
xl  = 24px
xxl = 32px
xxxl = 48px
```

## Components

### 1. PrimaryButton

Premium CTA button with gradient and glow effect.

**Features:**

- Indigo → Cyan gradient
- Soft glow on idle
- Hover lift effect
- Press compression
- Loading state support
- Optional icon
- Full width support

**Usage:**

```dart
PrimaryButton(
  label: 'Get Started',
  onPressed: () => handleAction(),
  icon: Icons.arrow_forward,
)
```

### 2. SecondaryButton

Elegant secondary action button.

**Features:**

- Translucent surface
- Subtle border
- Hover tint
- Minimal aesthetic
- Custom border color support

**Usage:**

```dart
SecondaryButton(
  label: 'Learn More',
  onPressed: () => navigate(),
  customBorderColor: AppColors.vividCyan,
)
```

### 3. AIActionButton

Intelligent, responsive button for AI actions.

**Features:**

- Animated glow effect
- Breathing pulse animation
- Animated border glow
- Circular design
- Custom glow color support
- Responsive interactions

**Usage:**

```dart
AIActionButton(
  label: 'Translate',
  onPressed: () => translate(),
  icon: Icons.auto_awesome,
  glowColor: AppColors.vividCyan,
)
```

### 4. FloatingMicButton

Signature floating microphone for voice input.

**Features:**

- Floating glass surface
- Animated cyan rings
- Radial glow
- Hold-to-talk interaction
- Speaking pulse animation
- Neumorphic depth accents

**Usage:**

```dart
FloatingMicButton(
  onPressed: () => onTap(),
  onLongPressStart: () => startRecording(),
  onLongPressEnd: (details) => stopRecording(),
  isActive: isRecording,
)
```

### 5. LessonContinueButton

Optimistic progression button.

**Features:**

- Encourages progression
- Subtle directional motion (arrow slides right on hover)
- Progress bar optional
- Fluid transitions
- Arrow animation

**Usage:**

```dart
LessonContinueButton(
  label: 'Continue',
  progress: 0.65,
  onPressed: () => continueLesson(),
  showArrow: true,
)
```

## Animation System

### Motion Timing

```dart
ultraFast: 100ms   // Micro-interactions
fast: 150ms        // Button press
normal: 250ms      // Standard transitions
slow: 350ms        // Entrance animations
slower: 500ms      // Large content
slowest: 700ms     // Complex transitions
```

### Easing Curves

- **easeInOutSmooth** - Cubic entrance/exit
- **easeOutSmooth** - Quick, smooth entrance
- **easeInSharp** - Sharp exit
- **fastOutSlowIn** - Sophisticated feel
- **glowPulse** - Breathing effect

## Shadows & Depth

### Shadow Levels

```dart
soft     // Subtle elevation (4px blur)
medium   // Standard cards (12px blur)
large    // Floating elements (24px blur)
glowCyan // Cyan accent glow
glowIndigo // Indigo accent glow
glowAmber // Amber accent glow
```

## Design Tokens

All design values are centralized in `core/theme/` for easy maintenance:

- ✅ Colors: `app_colors.dart`
- ✅ Gradients: `app_gradients.dart`
- ✅ Spacing: `app_spacing.dart`
- ✅ Radius: `app_radius.dart`
- ✅ Shadows: `app_shadows.dart`
- ✅ Typography: `app_text_styles.dart`
- ✅ Motion: `app_motion.dart`
- ✅ Theme: `app_theme.dart`

## Showcase Screens

### 1. Button Gallery

Interactive showcase of all button components with different states (default, loading, disabled).

### 2. Color System

Complete color palette with hex codes and semantic meaning.

### 3. Typography

All text styles demonstrated with sizes, weights, and colors.

### 4. Surface Gallery

Cards, glassmorphism, neumorphism, and glow effects.

### 5. Motion Playground

Interactive animations: scale, opacity, slide, rotation with timing information.

## Running the App

```bash
# Get dependencies
flutter pub get

# Run on connected device
flutter run

# Run with hot reload enabled
flutter run -v

# Build for production
flutter build apk    # Android
flutter build ios    # iOS
flutter build web    # Web
```

## Design Principles

### DO

✅ Use generous whitespace
✅ Layer translucency for depth
✅ Use soft, subtle borders
✅ Create gentle glow effects
✅ Build reusable widgets
✅ Centralize design tokens
✅ Write maintainable code
✅ Test across devices

### DON'T

❌ Create cluttered UIs
❌ Overuse animations
❌ Use excessive neon colors
❌ Include childish visuals
❌ Hardcode design values
❌ Create inconsistent spacing
❌ Copy/paste component code
❌ Skip accessibility

## State Management (Ready)

Riverpod is configured and ready for:

- Theme switching
- Component state
- Future lesson data
- User preferences

```dart
// Example ready for implementation
final appThemeProvider = StateNotifierProvider((ref) {
  return AppThemeNotifier();
});
```

## Extending the System

### Adding a New Component

1. Create file in `components/[category]/`
2. Use design tokens from `core/theme/`
3. Follow animation patterns
4. Add to showcase screen
5. Update component index

### Adding a New Showcase Screen

1. Create in `showcase/screens/`
2. Import and demonstrate components
3. Add to main navigation in `main.dart`
4. Export from `showcase/screens/index.dart`

## Performance Considerations

- ✅ Efficient animations with proper controllers
- ✅ Lazy loading of showcase screens
- ✅ Optimized gradients and shadows
- ✅ Minimal rebuilds with AnimatedBuilder
- ✅ Proper disposal of animation controllers

## Accessibility

- ✅ High contrast colors (WCAG AA compliant)
- ✅ Readable font sizes
- ✅ Clear button labels
- ✅ Semantic Material components
- ✅ Touch-friendly sizes (minimum 48x48 dp)

## Future Roadmap

- [ ] Additional components (cards, dialogs, sliders)
- [ ] Dark/light theme toggle
- [ ] Component API documentation
- [ ] Interactive color picker
- [ ] Animation curve visualizer
- [ ] Component code generator
- [ ] Design token export (CSS, JSON)
- [ ] Figma plugin integration

## Credits

Built as an internal design system for **Thingual**, inspired by:

- OpenAI's interface design
- Linear's minimalism
- Arc Browser's attention to detail
- Modern SaaS aesthetic

## License

Internal use only. Part of Thingual application.

---

**Version**: 0.1.0  
**Updated**: May 2026  
**Status**: 🚀 Active Development
