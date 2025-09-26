# MobileSAM Testing App

A Flutter application for testing MobileSAM (Mobile Segment Anything Model) on iPhone 15 Pro Max. This app provides a clean and fast UI for taking photos and using MobileSAM to segment items, with Firebase integration for storing segmented results.

## Features

- **Clean Camera Interface**: Fast and intuitive camera UI optimized for iPhone 15 Pro Max
- **MobileSAM Integration**: Real-time image segmentation using MobileSAM model
- **Firebase Storage**: Segmented items are stored in Firebase Firestore
- **Modern UI**: Clean, responsive design with Google Fonts and Material 3
- **State Management**: Efficient state management using Riverpod
- **Error Handling**: Comprehensive error handling and user feedback

## Tech Stack

- **Frontend**: Flutter (Dart)
- **State Management**: Riverpod
- **Backend**: Firebase (Firestore, Auth)
- **AI Model**: MobileSAM
- **Image Processing**: TensorFlow Lite

## Setup Instructions

### Prerequisites

1. Flutter SDK (latest stable version)
2. Xcode (for iOS development)
3. Firebase project setup
4. MobileSAM model file

### Installation

1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd Mobile-Camera-for-AI-Segmentation-Testing
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Firebase Setup**
   - Create a Firebase project
   - Enable Firestore and Authentication
   - Download `google-services.json` (Android) and `GoogleService-Info.plist` (iOS)
   - Update `firebase_options.dart` with your Firebase configuration

4. **MobileSAM Model**
   - Download the MobileSAM TensorFlow Lite model
   - Place it in `assets/models/mobilesam.tflite`

5. **Run the app**
   ```bash
   flutter run
   ```

## Project Structure

```
lib/
├── main.dart                 # App entry point
├── models/
│   └── segmented_item.dart  # Data model for segmented items
├── services/
│   └── mobilesam_service.dart # MobileSAM integration service
├── providers/
│   └── segmentation_provider.dart # Riverpod state management
└── screens/
    ├── home_screen.dart           # Main home screen
    ├── camera_screen.dart         # Camera interface
    ├── segmentation_result_screen.dart # Results display
    └── segmented_items_screen.dart    # Items gallery
```

## Usage

1. **Launch the app** on your iPhone 15 Pro Max
2. **Tap "Take Photo & Segment"** to open the camera
3. **Point the camera** at an object you want to segment
4. **Tap the capture button** to take a photo
5. **Wait for processing** - MobileSAM will analyze the image
6. **View results** - See the segmented item with metadata
7. **Browse all items** - Access your segmented items gallery

## Configuration

### Firebase Configuration

Update the following files with your Firebase project details:

- `firebase_options.dart` - Firebase configuration
- `android/app/google-services.json` - Android Firebase config
- `ios/Runner/GoogleService-Info.plist` - iOS Firebase config

### MobileSAM Model

1. Download the MobileSAM TensorFlow Lite model
2. Place it in `assets/models/mobilesam.tflite`
3. The app will automatically load the model on startup

## Development

### Adding New Features

1. **New Screens**: Add to `lib/screens/`
2. **New Services**: Add to `lib/services/`
3. **New Models**: Add to `lib/models/`
4. **State Management**: Update `lib/providers/`

### Testing

```bash
# Run tests
flutter test

# Run integration tests
flutter test integration_test/
```

## Troubleshooting

### Common Issues

1. **Camera not working**: Check camera permissions in device settings
2. **Model loading fails**: Verify the MobileSAM model file is in the correct location
3. **Firebase connection issues**: Check your Firebase configuration and internet connection

### Performance Optimization

- The app is optimized for iPhone 15 Pro Max with high-resolution camera support
- Image processing is done asynchronously to maintain UI responsiveness
- Firebase queries are optimized for fast loading

## Future Enhancements

- [ ] Real-time segmentation preview
- [ ] Batch processing capabilities
- [ ] Export segmented items
- [ ] Advanced filtering and search
- [ ] Integration with additional AI models

## Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Add tests if applicable
5. Submit a pull request

## License

This project is licensed under the MIT License - see the LICENSE file for details.