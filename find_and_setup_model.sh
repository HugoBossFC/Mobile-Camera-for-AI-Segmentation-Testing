#!/bin/bash

echo "🔍 MobileSAM Model Setup Script"
echo "================================"

# Function to search for MobileSAM repository
find_mobilesam() {
    echo "🔍 Searching for MobileSAM repository..."
    
    # Common locations to search
    search_paths=(
        "/Users/hugoputigna"
        "/Users/hugoputigna/Desktop"
        "/Users/hugoputigna/Downloads"
        "/Users/hugoputigna/Documents"
        "/Users/hugoputigna/Projects"
    )
    
    for path in "${search_paths[@]}"; do
        if [ -d "$path" ]; then
            echo "Searching in: $path"
            find "$path" -name "*mobile*" -type d 2>/dev/null | head -5
            find "$path" -name "*sam*" -type d 2>/dev/null | head -5
        fi
    done
}

# Function to create mock model
create_mock_model() {
    echo "🔧 Creating mock TensorFlow Lite model..."
    
    # Create a simple Python script to generate a mock model
    cat > create_mock_model.py << 'EOF'
import tensorflow as tf
import numpy as np

# Create a simple mock model
model = tf.keras.Sequential([
    tf.keras.layers.Input(shape=(1024, 1024, 3)),
    tf.keras.layers.Conv2D(32, 3, activation='relu', padding='same'),
    tf.keras.layers.Conv2D(64, 3, activation='relu', padding='same'),
    tf.keras.layers.Conv2D(1, 1, activation='sigmoid', padding='same')
])

# Convert to TensorFlow Lite
converter = tf.lite.TFLiteConverter.from_keras_model(model)
converter.optimizations = [tf.lite.Optimize.DEFAULT]

# Convert and save
tflite_model = converter.convert()

# Save to assets directory
with open('assets/models/mobilesam.tflite', 'wb') as f:
    f.write(tflite_model)

print("✅ Mock model created successfully!")
EOF

    # Run the Python script
    python3 create_mock_model.py
    
    # Clean up
    rm create_mock_model.py
}

# Function to download a pre-converted model
download_model() {
    echo "📥 Attempting to download MobileSAM model..."
    
    # Create models directory
    mkdir -p assets/models
    
    # Try to download from a reliable source
    # Note: You'll need to replace this with an actual MobileSAM TFLite model URL
    echo "⚠️  Please manually download a MobileSAM TensorFlow Lite model"
    echo "   and place it in assets/models/mobilesam.tflite"
    echo ""
    echo "You can find MobileSAM models at:"
    echo "- Hugging Face: https://huggingface.co/models?search=mobilesam"
    echo "- GitHub releases: https://github.com/facebookresearch/MobileSAM/releases"
}

# Main execution
echo "Starting MobileSAM model setup..."

# Search for existing MobileSAM repository
find_mobilesam

echo ""
echo "Choose an option:"
echo "1. I found my MobileSAM repository - help me convert it"
echo "2. Download a pre-converted model"
echo "3. Create a mock model for development"
echo "4. Skip model setup for now"

read -p "Enter your choice (1-4): " choice

case $choice in
    1)
        echo "Please provide the path to your MobileSAM repository:"
        read -p "Path: " mobilesam_path
        if [ -d "$mobilesam_path" ]; then
            echo "Found MobileSAM at: $mobilesam_path"
            echo "Looking for existing TensorFlow Lite models..."
            find "$mobilesam_path" -name "*.tflite" -exec cp {} assets/models/mobilesam.tflite \;
            if [ -f "assets/models/mobilesam.tflite" ]; then
                echo "✅ Model copied successfully!"
            else
                echo "❌ No .tflite file found. Creating mock model instead..."
                create_mock_model
            fi
        else
            echo "❌ Path not found. Creating mock model instead..."
            create_mock_model
        fi
        ;;
    2)
        download_model
        ;;
    3)
        create_mock_model
        ;;
    4)
        echo "⏭️  Skipping model setup. You can add the model later."
        ;;
    *)
        echo "❌ Invalid choice. Creating mock model for development..."
        create_mock_model
        ;;
esac

echo ""
echo "🎉 Setup complete!"
echo ""
echo "Next steps:"
echo "1. Run: flutter pub get"
echo "2. Run: flutter run"
echo ""
echo "Your model should be at: assets/models/mobilesam.tflite"
ls -la assets/models/ 2>/dev/null || echo "Models directory not found"
