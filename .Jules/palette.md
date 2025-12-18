## 2024-05-23 - Interactive & Accessible Page Indicators
**Learning:** `PageView` indicators (dots) are often overlooked in accessibility. Screen readers see them as static images unless wrapped in `Semantics`. Also, they are often too small for comfortable touch.
**Action:** Always wrap page indicators in `Semantics` (label "Page X of Y") and `GestureDetector` (with transparent padding for min 44px hit area) to allow direct navigation.
