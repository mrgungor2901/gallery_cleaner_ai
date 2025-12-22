# Palette's Journal

## 2024-05-22 - Flutter Semantics
**Learning:** Flutter's standard widgets like `IconButton` often need explicit `tooltip` or `Semantics` wrapper for full accessibility, especially for icon-only buttons.
**Action:** Always check `tooltip` property on `IconButton` and wrap custom tapables in `Semantics(label: '...', child: ...)`
