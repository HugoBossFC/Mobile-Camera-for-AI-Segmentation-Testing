import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/segmented_item.dart';
import '../services/mobilesam_service.dart';

final mobileSAMServiceProvider = Provider<MobileSAMService>((ref) {
  final service = MobileSAMService();
  service.initialize();
  ref.onDispose(() => service.dispose());
  return service;
});

final segmentationStateProvider = NotifierProvider<SegmentationNotifier, SegmentationState>(SegmentationNotifier.new);

class SegmentationState {
  final bool isLoading;
  final List<SegmentedItem> segmentedItems;
  final String? error;

  const SegmentationState({
    this.isLoading = false,
    this.segmentedItems = const [],
    this.error,
  });

  SegmentationState copyWith({
    bool? isLoading,
    List<SegmentedItem>? segmentedItems,
    String? error,
  }) {
    return SegmentationState(
      isLoading: isLoading ?? this.isLoading,
      segmentedItems: segmentedItems ?? this.segmentedItems,
      error: error ?? this.error,
    );
  }
}

class SegmentationNotifier extends Notifier<SegmentationState> {
  late final MobileSAMService _mobileSAMService;
  // late final FirebaseFirestore _firestore;

  @override
  SegmentationState build() {
    _mobileSAMService = ref.read(mobileSAMServiceProvider);
    // _firestore = FirebaseFirestore.instance;
    // _loadSegmentedItems();
    return const SegmentationState();
  }

  // Temporarily disabled Firebase functionality
  // Future<void> _loadSegmentedItems() async {
  //   try {
  //     final querySnapshot = await _firestore
  //         .collection('segmented_items')
  //         .orderBy('timestamp', descending: true)
  //         .get();

  //     final items = querySnapshot.docs
  //         .map((doc) => SegmentedItem.fromMap(doc.data()))
  //         .toList();

  //     state = state.copyWith(segmentedItems: items);
  //   } catch (e) {
  //     state = state.copyWith(error: 'Failed to load segmented items: $e');
  //   }
  // }

  Future<void> segmentImage(String imagePath) async {
    state = state.copyWith(isLoading: true, error: null);

    try {
      final segmentedItem = await _mobileSAMService.segmentImage(imagePath);
      
      if (segmentedItem != null) {
        // Temporarily save locally only (no Firebase)
        // await _firestore
        //     .collection('segmented_items')
        //     .doc(segmentedItem.id)
        //     .set(segmentedItem.toMap());

        // Update local state
        final updatedItems = [segmentedItem, ...state.segmentedItems];
        state = state.copyWith(
          isLoading: false,
          segmentedItems: updatedItems,
        );
      } else {
        state = state.copyWith(
          isLoading: false,
          error: 'Failed to segment image',
        );
      }
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: 'Error during segmentation: $e',
      );
    }
  }

  Future<void> deleteSegmentedItem(String itemId) async {
    try {
      // Temporarily delete locally only (no Firebase)
      // await _firestore.collection('segmented_items').doc(itemId).delete();
      
      final updatedItems = state.segmentedItems
          .where((item) => item.id != itemId)
          .toList();
      
      state = state.copyWith(segmentedItems: updatedItems);
    } catch (e) {
      state = state.copyWith(error: 'Failed to delete item: $e');
    }
  }

  void clearError() {
    state = state.copyWith(error: null);
  }
}