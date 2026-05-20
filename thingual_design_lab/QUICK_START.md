# Quick Start Guide

## 🚀 Get Running in 60 Seconds

### Step 1: Install Dependencies

```bash
flutter pub get
```

### Step 2: Run the App

```bash
flutter run
```

### Step 3: Explore!

- Browse the left navigation sidebar
- Click any tab to view components
- Interact with all buttons and animations

---

## 📱 What You'll See

### Main Navigation

- **Buttons** - 5 interactive button components
- **Colors** - Full color palette with hex codes
- **Typography** - All text styles
- **Surfaces** - Cards, depth, effects
- **Motion** - Animation demonstrations

### Each Screen Shows

- 🎨 Component variations
- 🎭 Different states (default, hover, loading, disabled)
- 📝 Design patterns and usage
- ✨ Premium animations

---

## 🎯 Key Features to Try

### PrimaryButton

```dart
PrimaryButton(
  label: 'Get Started',
  onPressed: () { },
  icon: Icons.arrow_forward,
)
```

- **Hover**: Lifts with glow
- **Press**: Compresses smoothly
- **Loading**: Shows fading state

### FloatingMicButton

```dart
FloatingMicButton(
  onLongPressStart: () => startRecording(),
  onLongPressEnd: (d) => stopRecording(),
)
```

- **Tap**: Single action
- **Hold**: Recording interaction
- **Active**: Animated rings + glow

### LessonContinueButton

```dart
LessonContinueButton(
  label: 'Continue',
  progress: 0.65,
)
```

- **Hover**: Arrow slides right
- **Progress**: Bar fills smoothly
- **Feedback**: Snackbar on tap

---

## 🎨 Using Components

### Import Components

```dart
import 'package:thingual_design_lab/components/buttons/index.dart';
```

### Import Design Tokens

```dart
import 'package:thingual_design_lab/core/theme/app_colors.dart';
import 'package:thingual_design_lab/core/theme/app_text_styles.dart';
import 'package:thingual_design_lab/core/theme/app_spacing.dart';
```

### Use in Your Widget

```dart
class MyScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          // Use design tokens
          Text(
            'Welcome',
            style: AppTextStyles.displayMedium,
          ),
          SizedBox(height: AppSpacing.xl),

          // Use components
          PrimaryButton(
            label: 'Start',
            onPressed: () => handleStart(),
          ),
          SizedBox(height: AppSpacing.lg),
          SecondaryButton(
            label: 'Learn More',
            onPressed: () => learnMore(),
          ),
        ],
      ),
    );
  }
}
```

---

## 📐 Design Tokens Quick Reference

### Colors

```dart
AppColors.deepIndigo     // #4338CA
AppColors.vividCyan      // #06B6D4
AppColors.amber          // #F59E0B
AppColors.ink            // #0F172A
AppColors.cloud          // #F8FAFC
```

### Spacing

```dart
AppSpacing.xs    // 4px
AppSpacing.sm    // 8px
AppSpacing.md    // 12px
AppSpacing.lg    // 16px
AppSpacing.xl    // 24px
AppSpacing.xxl   // 32px
AppSpacing.xxxl  // 48px
```

### Text Styles

```dart
AppTextStyles.displayLarge    // 48px bold
AppTextStyles.headingLarge    // 24px semibold
AppTextStyles.bodyLarge       // 16px regular
AppTextStyles.labelLarge      // 14px semibold
AppTextStyles.monoLarge       // 14px monospace
```

### Motion

```dart
AppMotion.ultraFast  // 100ms
AppMotion.fast       // 150ms
AppMotion.normal     // 250ms
AppMotion.slow       // 350ms
AppMotion.slower     // 500ms
```

---

## 🔧 Customization

### Change Colors

Edit: `lib/core/theme/app_colors.dart`

```dart
static const Color deepIndigo = Color(0xFF4338CA); // Change here
```

### Change Spacing

Edit: `lib/core/theme/app_spacing.dart`

```dart
static const double lg = 16; // Change here
```

### Change Typography

Edit: `lib/core/theme/app_text_styles.dart`

```dart
static const TextStyle headingLarge = TextStyle(
  fontSize: 24, // Adjust size
  fontWeight: FontWeight.w600,
);
```

### Change Animations

Edit: `lib/core/theme/app_motion.dart`

```dart
static const Duration normal = Duration(milliseconds: 250); // Change timing
```

---

## 📖 Documentation

### Complete Reference

[DESIGN_SYSTEM.md](./DESIGN_SYSTEM.md) - Full documentation

### Project Summary

[IMPLEMENTATION_SUMMARY.md](./IMPLEMENTATION_SUMMARY.md) - What was built

### File Reference

[PROJECT_FILES.md](./PROJECT_FILES.md) - All files explained

---

## ⚡ Performance Tips

- ✅ Animations run at 60fps
- ✅ Controllers properly disposed
- ✅ No memory leaks
- ✅ Optimized gradients and shadows
- ✅ Minimal widget rebuilds

---

## 🆘 Troubleshooting

### App won't build?

```bash
flutter clean
flutter pub get
flutter run
```

### Hot reload not working?

```bash
flutter run --no-hot
```

### Need to rebuild fonts?

```bash
flutter clean
flutter run
```

---

## 🎓 Learning Resources

### Inside the App

- View all components live
- See animations in action
- Inspect colors and spacing
- Read showcase descriptions

### In the Code

- Comments explain complex logic
- Design tokens are well-organized
- Reusable patterns throughout
- Clean, readable code

---

## 🚀 Next Steps

### To Use in Main App

1. Copy `lib/core/theme/`
2. Copy `lib/components/`
3. Import components where needed
4. Customize colors/spacing as desired

### To Extend

1. Add new components in `lib/components/`
2. Use design tokens for consistency
3. Follow animation patterns
4. Test on multiple devices

### To Deploy

1. Update version in pubspec.yaml
2. Build for target platform
3. Submit to app store/play store

---

## 💡 Pro Tips

### Use Color Tokens

```dart
// ❌ Bad
color: Color(0xFF4338CA)

// ✅ Good
color: AppColors.deepIndigo
```

### Use Spacing Tokens

```dart
// ❌ Bad
padding: EdgeInsets.all(16),

// ✅ Good
padding: EdgeInsets.all(AppSpacing.lg),
```

### Use Text Tokens

```dart
// ❌ Bad
style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),

// ✅ Good
style: AppTextStyles.headingLarge,
```

### Use Motion Curves

```dart
// ❌ Bad
duration: Duration(milliseconds: 250),

// ✅ Good
duration: AppMotion.normal,
```

---

## 📞 Support

For questions about:

- **Components**: See showcase app
- **Design System**: Read DESIGN_SYSTEM.md
- **Files**: Check PROJECT_FILES.md
- **Implementation**: Review IMPLEMENTATION_SUMMARY.md

---

## ✅ Checklist

- [ ] Dependencies installed (`flutter pub get`)
- [ ] App runs successfully (`flutter run`)
- [ ] Can navigate all showcase screens
- [ ] Buttons respond to interactions
- [ ] Animations play smoothly
- [ ] Colors display correctly
- [ ] Text is readable
- [ ] Ready to integrate into main app

---

**Status**: ✅ All systems go!  
**Version**: 0.1.0  
**Quality**: Premium ⭐⭐⭐⭐⭐

Happy building! 🚀
