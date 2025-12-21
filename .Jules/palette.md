## 2024-05-23 - Accessibility in Custom Gestures
**Learning:** Custom interactive elements using `GestureDetector` (like selection toggles) are invisible to screen readers unless explicitly wrapped in `Semantics`.
**Action:** Always wrap `GestureDetector` with `Semantics(button: true, label: 'Action Name', ...)` when building custom controls.

## 2024-05-23 - Turkish Localization Consistency
**Learning:** The application uses hardcoded Turkish strings (e.g., 'Galeri', 'Yenile'). Adding accessibility labels must respect this localization choice.
**Action:** Use Turkish labels for `tooltip` and `Semantics` (e.g., 'Ara', 'Seç') to maintain consistency with the existing UI.
