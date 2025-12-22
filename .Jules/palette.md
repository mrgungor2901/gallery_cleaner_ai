## 2024-05-22 - Missing Tooltips on Icon Buttons
**Learning:** Icon-only buttons (like Search, Settings) are common in Flutter AppBars but often miss the `tooltip` property, which is critical for accessibility and desktop/web hover states.
**Action:** Always verify `IconButton` and `PopupMenuButton` have a descriptive localized `tooltip` property.
