## 2024-05-23 - Localization Consistency
**Learning:** This application uses hardcoded Turkish strings directly in widgets (e.g., 'Galeri', 'Fotoğraf ara...').
**Action:** When adding accessibility labels (tooltips, semantics), match the existing language (Turkish) instead of defaulting to English, unless a localization system is introduced.

## 2024-05-23 - Touch Target Expansion
**Learning:** Flutter's `GestureDetector` only captures taps on its child's visible area. Small icons (24x24) are hard to tap.
**Action:** Wrap small interactive elements in a transparent Container with at least 48x48 dimensions to ensure accessible touch targets without changing the visual layout.
