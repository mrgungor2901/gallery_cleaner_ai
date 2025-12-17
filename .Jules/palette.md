# Palette's Journal

## 2024-05-22 - Initial Setup
**Learning:** This is a new journal file.
**Action:** I will record critical UX/a11y learnings here.

## 2024-05-22 - Onboarding Indicators
**Learning:** Flutter `AnimatedContainer` used for page indicators are not interactive or accessible by default. Users often try to tap indicators to navigate.
**Action:** Always wrap page indicators in `Semantics(button: true)` and `GestureDetector` to improve accessibility and provide expected navigation behavior.
