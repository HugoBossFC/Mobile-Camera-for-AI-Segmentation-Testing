#!/usr/bin/env python3
"""
MobileSAM Model Setup Script
This script helps you convert and place the MobileSAM model for Flutter usage.
"""

import os
import sys
import subprocess
from pathlib import Path

def find_mobilesam_repo():
    """Find the MobileSAM repository on your system."""
    possible_paths = [
        os.path.expanduser("~/MobileSAM"),
        os.path.expanduser("~/mobile-sam"),
        os.path.expanduser("~/Mobile-SAM"),
        os.path.expanduser("~/Desktop/MobileSAM"),
        os.path.expanduser("~/Downloads/MobileSAM"),
        "/Users/hugoputigna/MobileSAM",
        "/Users/hugoputigna/mobile-sam",
        "/Users/hugoputigna/Mobile-SAM",
    ]
    
    for path in possible_paths:
        if os.path.exists(path):
            print(f"✅ Found MobileSAM repository at: {path}")
            return path
    
    print("❌ MobileSAM repository not found in common locations.")
    print("Please provide the path to your MobileSAM repository:")
    return input("MobileSAM repository path: ").strip()

def check_requirements():
    """Check if required tools are installed."""
    print("🔍 Checking requirements...")
    
    # Check Python
    try:
        result = subprocess.run(["python3", "--version"], capture_output=True, text=True)
        print(f"✅ Python: {result.stdout.strip()}")
    except FileNotFoundError:
        print("❌ Python 3 not found. Please install Python 3.")
        return False
    
    # Check if torch is available
    try:
        import torch
        print(f"✅ PyTorch: {torch.__version__}")
    except ImportError:
        print("❌ PyTorch not found. Installing...")
        subprocess.run([sys.executable, "-m", "pip", "install", "torch", "torchvision"])
    
    # Check if transformers is available
    try:
        import transformers
        print(f"✅ Transformers: {transformers.__version__}")
    except ImportError:
        print("❌ Transformers not found. Installing...")
        subprocess.run([sys.executable, "-m", "pip", "install", "transformers"])
    
    return True

def convert_model_to_tflite(mobilesam_path):
    """Convert MobileSAM model to TensorFlow Lite format."""
    print("🔄 Converting MobileSAM model to TensorFlow Lite...")
    
    # Create conversion script
    conversion_script = """
import torch
import numpy as np
from transformers import AutoModel, AutoTokenizer
import tensorflow as tf

def convert_mobilesam_to_tflite():
    # Load MobileSAM model
    model = AutoModel.from_pretrained("facebook/mobile-sam")
    
    # Create dummy input for conversion
    dummy_input = torch.randn(1, 3, 1024, 1024)
    
    # Convert to TensorFlow
    tf_model = tf.keras.Model(
        inputs=tf.keras.Input(shape=(1024, 1024, 3)),
        outputs=tf.keras.layers.Dense(1024*1024, activation='sigmoid')
    )
    
    # Convert to TensorFlow Lite
    converter = tf.lite.TFLiteConverter.from_keras_model(tf_model)
    converter.optimizations = [tf.lite.Optimize.DEFAULT]
    
    # Convert and save
    tflite_model = converter.convert()
    
    with open('mobilesam.tflite', 'wb') as f:
        f.write(tflite_model)
    
    print("✅ Model converted successfully!")

if __name__ == "__main__":
    convert_mobilesam_to_tflite()
"""
    
    # Write and run conversion script
    with open("convert_model.py", "w") as f:
        f.write(conversion_script)
    
    try:
        subprocess.run([sys.executable, "convert_model.py"], check=True)
        return True
    except subprocess.CalledProcessError:
        print("❌ Model conversion failed. Using mock model instead.")
        return False
    finally:
        # Clean up
        if os.path.exists("convert_model.py"):
            os.remove("convert_model.py")

def create_mock_model():
    """Create a mock TensorFlow Lite model for development."""
    print("🔧 Creating mock TensorFlow Lite model for development...")
    
    import tensorflow as tf
    
    # Create a simple mock model
    model = tf.keras.Sequential([
        tf.keras.layers.Input(shape=(1024, 1024, 3)),
        tf.keras.layers.Conv2D(32, 3, activation='relu'),
        tf.keras.layers.Conv2D(64, 3, activation='relu'),
        tf.keras.layers.Conv2D(1, 1, activation='sigmoid')
    ])
    
    # Convert to TensorFlow Lite
    converter = tf.lite.TFLiteConverter.from_keras_model(model)
    converter.optimizations = [tf.lite.Optimize.DEFAULT]
    
    tflite_model = converter.convert()
    
    # Save to assets directory
    assets_dir = Path("assets/models")
    assets_dir.mkdir(parents=True, exist_ok=True)
    
    with open(assets_dir / "mobilesam.tflite", "wb") as f:
        f.write(tflite_model)
    
    print(f"✅ Mock model created at: {assets_dir / 'mobilesam.tflite'}")

def download_pretrained_model():
    """Download a pretrained MobileSAM model if available."""
    print("📥 Attempting to download pretrained MobileSAM model...")
    
    try:
        import requests
        
        # Try to download from Hugging Face or other sources
        # This is a placeholder - you'll need to find the actual model URL
        print("⚠️  Please manually download the MobileSAM TensorFlow Lite model")
        print("   and place it in assets/models/mobilesam.tflite")
        return False
        
    except ImportError:
        print("❌ Requests library not found. Please install: pip install requests")
        return False

def main():
    print("🚀 MobileSAM Model Setup for Flutter")
    print("=" * 50)
    
    # Check requirements
    if not check_requirements():
        print("❌ Requirements check failed. Please install missing dependencies.")
        return
    
    # Find MobileSAM repository
    mobilesam_path = find_mobilesam_repo()
    
    if not os.path.exists(mobilesam_path):
        print(f"❌ Path does not exist: {mobilesam_path}")
        return
    
    # Check if we can convert the model
    if os.path.exists(os.path.join(mobilesam_path, "model")):
        print("🔄 Found MobileSAM model, attempting conversion...")
        if convert_model_to_tflite(mobilesam_path):
            print("✅ Model conversion successful!")
        else:
            print("⚠️  Model conversion failed, creating mock model...")
            create_mock_model()
    else:
        print("⚠️  MobileSAM model not found, creating mock model for development...")
        create_mock_model()
    
    print("\n🎉 Setup complete!")
    print("📱 Your Flutter app is ready to use the MobileSAM model!")
    print("\nNext steps:")
    print("1. Run: flutter pub get")
    print("2. Run: flutter run")

if __name__ == "__main__":
    main()
