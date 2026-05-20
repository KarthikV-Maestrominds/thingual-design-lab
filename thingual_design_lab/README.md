# Thingual Design Lab

A premium, production-quality **Flutter Design System** and **Component Showcase** for Thingual - an AI-powered language learning application.

## 🎨 What is This?

This is **NOT the main Thingual app**. This is an **internal design laboratory** for building and showcasing premium UI components. It serves as:

- ✨ **Component Library** - 5 premium button components ready to use
- 🎭 **Design System** - Centralized tokens, colors, typography, animations
- 🔬 **Playground** - Experiment with animations and interactions
- 📖 **Reference** - Best practices for building premium AI-native UI

## 🚀 Features

### 5 Premium Button Components

1. **PrimaryButton** - CTA with gradient glow
2. **SecondaryButton** - Subtle secondary actions
3. **AIActionButton** - Intelligent, responsive buttons
4. **FloatingMicButton** - Voice interaction button (signature component)
5. **LessonContinueButton** - Optimistic progression buttons

### Design System

- 🎨 Complete color palette (Indigo, Cyan, Amber)
- 📝 Typography system (Outfit + JetBrains Mono)
- 📐 Spacing scale (4px base unit)
- 🌀 Animation system (smooth, intentional motion)
- 💫 Elevation & depth (shadows, gradients, glow)
- 🎭 Neumorphic accents and glassmorphism

### Showcase Screens

- 🔘 **Button Gallery** - Interactive button showcase
- 🎨 **Color System** - Full color palette
- 📝 **Typography** - All text styles
- 🪟 **Surface Gallery** - Cards, depth, effects
- 🎬 **Motion Playground** - Animation demonstrations

## 🏗️ Architecture

```
lib/
├── core/theme/          # Design tokens (colors, spacing, motion)
├── components/buttons/  # 5 reusable button components
└── showcase/screens/    # Component showcase & demo screens
```

See [DESIGN_SYSTEM.md](./DESIGN_SYSTEM.md) for complete documentation.

## 🎯 Design Philosophy

- **Premium** - Every pixel polished
- **Modern** - Inspired by OpenAI, Linear, Arc Browser
- **Intentional** - No fluff, purposeful motion
- **AI-Native** - Feels intelligent and responsive
- **Accessible** - High contrast, readable, keyboard-friendly

## 🛠️ Tech Stack

```
Flutter + Riverpod + Material 3
```

- Flutter: Cross-platform UI
- Riverpod: State management (ready for expansion)
- Material 3: Design foundation
- Custom Animations: Smooth transitions & interactions

## 📦 Getting Started

### Prerequisites

- Flutter 3.11.1+
- Dart 3.11.1+

### Installation

```bash
# Clone and enter directory
cd thingual_design_lab

# Get dependencies
flutter pub get

# Run the app
flutter run
```

### Running on Different Devices

```bash
# List available devices
flutter devices

# Run on specific device
flutter run -d <device_id>

# Run on web
flutter run -d chrome

# Run on mobile device
flutter run -d android
flutter run -d ios
```

## 📚 Documentation

- **[DESIGN_SYSTEM.md](./DESIGN_SYSTEM.md)** - Complete design system documentation
- **Component README** - Each component is well-documented with examples
- **Showcase App** - Interactive demos of all components

## 🎨 Color Palette

| Color       | Value     | Usage               |
| ----------- | --------- | ------------------- |
| Deep Indigo | `#4338CA` | Primary brand       |
| Vivid Cyan  | `#06B6D4` | Accent & highlights |
| Amber       | `#F59E0B` | Secondary accents   |
| Ink         | `#0F172A` | Dark background     |
| Cloud       | `#F8FAFC` | Light surface       |

## ✨ Animation Timing

| Duration   | Milliseconds | Usage                |
| ---------- | ------------ | -------------------- |
| Ultra Fast | 100ms        | Micro-interactions   |
| Fast       | 150ms        | Button press         |
| Normal     | 250ms        | Standard transitions |
| Slow       | 350ms        | Entrance animations  |
| Slower     | 500ms        | Large content        |

## 🔧 Component Examples

### PrimaryButton

```dart
PrimaryButton(
  label: 'Get Started',
  icon: Icons.arrow_forward,
  onPressed: () => handleAction(),
)
```

### FloatingMicButton

```dart
FloatingMicButton(
  onLongPressStart: () => startRecording(),
  onLongPressEnd: () => stopRecording(),
  isActive: isRecording,
)
```

### AIActionButton

```dart
AIActionButton(
  label: 'Translate',
  icon: Icons.auto_awesome,
  glowColor: AppColors.vividCyan,
  onPressed: () => translate(),
)
```

## 🚀 Performance

- ✅ Optimized animations with proper controller disposal
- ✅ Efficient gradients and shadows
- ✅ Minimal widget rebuilds
- ✅ Lazy loading of screens
- ✅ No memory leaks

## ♿ Accessibility

- ✅ WCAG AA compliant color contrast
- ✅ Readable font sizes (min 12px)
- ✅ Touch-friendly sizes (48x48 dp minimum)
- ✅ Semantic Material components
- ✅ Keyboard navigation support

## 🔮 Future Roadmap

- [ ] Additional components (cards, dialogs, inputs)
- [ ] Theme switcher (dark/light)
- [ ] Component API docs
- [ ] Animation curve visualizer
- [ ] Design token export (CSS, JSON)
- [ ] Figma plugin

## 📞 Support

For questions or feedback, reach out to the Thingual design team.

## 📄 License

Internal use only. Part of Thingual application.

---

**Build Status**: ✅ Production Ready  
**Version**: 0.1.0  
**Last Updated**: May 2026
