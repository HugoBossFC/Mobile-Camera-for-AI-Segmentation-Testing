# MobileSAM Model Setup Guide

## Quick Setup Steps

### 1. **Find Your MobileSAM Repository**
```bash
# Search for MobileSAM on your system
find /Users/hugoputigna -name "*mobile*" -type d 2>/dev/null
find /Users/hugoputigna -name "*sam*" -type d 2>/dev/null
```

### 2. **Get the TensorFlow Lite Model**

#### Option A: Download Pre-converted Model (Recommended)
```bash
# Navigate to your project
cd /Users/hugoputigna/Mobile-Camera-for-AI-Segmentation-Testing

# Create the models directory
mkdir -p assets/models

# Download a pre-converted MobileSAM TensorFlow Lite model
# You can find these on Hugging Face or GitHub releases
curl -L -o assets/models/mobilesam.tflite "https://huggingface.co/models/mobilesam/tflite"
```

#### Option B: Convert from Your MobileSAM Repository
If you have the MobileSAM repository locally:

```bash
# Navigate to your MobileSAM repository
cd /path/to/your/MobileSAM

# Look for existing TensorFlow Lite models
find . -name "*.tflite" -o -name "*.onnx" -o -name "*.pt"

# If you find a .tflite file, copy it:
cp path/to/mobilesam.tflite /Users/hugoputigna/Mobile-Camera-for-AI-Segmentation-Testing/assets/models/
```

#### Option C: Convert PyTorch Model to TensorFlow Lite
```python
# Create this script in your MobileSAM repository
import torch
import tensorflow as tf
from transformers import AutoModel

# Load MobileSAM model
model = AutoModel.from_pretrained("facebook/mobile-sam")

# Convert to TensorFlow Lite
# (This is a simplified example - you may need to adjust based on your model)
```

### 3. **Verify the Model is in Place**
```bash
# Check if the model file exists
ls -la assets/models/

# Should show: mobilesam.tflite
```

### 4. **Update Flutter Dependencies**
```bash
# Run this in your project directory
flutter pub get
```

### 5. **Test the App**
```bash
# Run on your iPhone 15 Pro Max
flutter run
```

## Alternative: Use Mock Model for Development

If you can't get the actual MobileSAM model right now, the app includes a mock model that will work for testing the UI and flow:

```bash
# The app will automatically create a mock model if none is found
# This allows you to test the complete user experience
```

## Model Requirements

- **Format**: TensorFlow Lite (.tflite)
- **Input Size**: 1024x1024x3 (RGB image)
- **Output**: Segmentation mask
- **File Size**: Should be under 100MB for mobile deployment

## Troubleshooting

### If you get "Model not found" error:
1. Check the file exists: `ls -la assets/models/mobilesam.tflite`
2. Verify the file is not corrupted
3. Check the model path in the code matches your file location

### If the model is too large:
1. Try quantized versions of MobileSAM
2. Use model compression techniques
3. Consider using a smaller variant

### If conversion fails:
1. Use pre-converted models from Hugging Face
2. Try different conversion tools
3. Use the mock model for development

## Next Steps

Once you have the model in place:

1. **Test the camera functionality**
2. **Verify segmentation works**
3. **Check Firebase storage**
4. **Optimize for your specific use case**

The app is designed to work with or without the actual model - you can develop and test the UI flow using the mock model, then replace it with the real MobileSAM model when ready.
