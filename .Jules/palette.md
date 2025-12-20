## 2024-05-23 - Missing Tooltips on IconButtons
**Learning:** Common standard Flutter widgets like `IconButton` and `PopupMenuButton` often lack accessibility labels by default. Developers must explicitly provide the `tooltip` property.
**Action:** When using `IconButton` or `PopupMenuButton`, always add a `tooltip` describing the action (e.g., 'Search', 'More options'). This helps both screen reader users and mouse users.
