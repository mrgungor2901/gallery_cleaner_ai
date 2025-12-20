import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:gallery_cleaner_ai/features/gallery/widgets/gallery_app_bar.dart';
import 'package:gallery_cleaner_ai/features/gallery/providers/gallery_provider.dart';

class MockGalleryProvider extends ChangeNotifier implements GalleryProvider {
  @override
  void searchPhotos(String query) {}

  @override
  void refresh() {}

  // Implement other required members with dummy values
  @override
  GalleryState get state => GalleryState.loaded;
  @override
  List get photos => [];
  @override
  List get allPhotos => [];
  @override
  String get searchQuery => '';
  @override
  MediaTypeFilter get mediaTypeFilter => MediaTypeFilter.all;
  @override
  bool get hasPermission => true;
  @override
  String? get errorMessage => null;
  @override
  bool get hasMorePhotos => false;
  @override
  bool get isLoadingMore => false;
  @override
  bool get isLoadingInBackground => false;
  @override
  int get photoCount => 0;
  @override
  int get videoCount => 0;
  @override
  int get totalMediaCount => 0;
  @override
  int get totalPhotos => 0;
  @override
  int get displayedPhotos => 0;
  @override
  Map<String, List> get groupedPhotos => {};

  @override
  Future<void> initialize() async {}
  @override
  Future<void> requestPermission() async {}
  @override
  Future<void> loadMorePhotos() async {}
  @override
  void setMediaTypeFilter(MediaTypeFilter filter) {}
  @override
  String formatMonthForDisplay(String monthKey) => '';
  @override
  Future<void> deletePhotos(List photosToDelete) async {}
  @override
  Future<void> scanMedia() async {}
  @override
  Future<void> startCleaning() async {}
}

void main() {
  testWidgets('GalleryAppBar tooltip test', (WidgetTester tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: ChangeNotifierProvider<GalleryProvider>(
            create: (_) => MockGalleryProvider(),
            child: const CustomScrollView(
              slivers: [
                GalleryAppBar(),
              ],
            ),
          ),
        ),
      ),
    );

    // Initial state: Search is closed
    final searchButton = find.widgetWithIcon(IconButton, Icons.search);
    expect(searchButton, findsOneWidget);

    // Verify tooltips exist
    expect(find.byTooltip('Ara'), findsOneWidget);
    expect(find.byTooltip('Diğer Seçenekler'), findsOneWidget);
  });
}
