## 2024-05-23 - Custom Gesture Detectors need explicit Semantics
**Learning:** Flutter's `GestureDetector` is not accessible by default. It requires a `Semantics` widget wrapping it to provide `label`, `button: true`, and other properties so screen readers can interact with it.
**Action:** Always wrap custom interactive elements (like `GestureDetector` or `InkWell` without default semantics) with `Semantics` widget. Ensure `excludeSemantics` is used correctly if the child has misleading semantics.
