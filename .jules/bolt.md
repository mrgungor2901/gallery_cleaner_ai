## 2024-05-23 - [LRU Caching for Platform Channels]
**Learning:** Flutter's Platform Channels (MethodChannels) have overhead. Repeatedly calling native methods (like fetching thumbnails via `photo_manager`) can cause jank during rapid scrolling.
**Action:** Implement a Dart-side LRU cache for frequently accessed, small native resources (like thumbnails) to bypass the bridge. Use `LinkedHashMap` for an efficient O(1) LRU implementation.
