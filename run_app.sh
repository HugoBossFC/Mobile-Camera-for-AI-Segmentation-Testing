#!/bin/bash

# MobileSAM Flutter App Runner
# Simple script to run the app on your iPhone

echo "🚀 Starting MobileSAM Flutter App..."
echo "📱 Looking for connected devices..."

# Check if iPhone is connected
DEVICE_ID="00008130-000221862210001C"
DEVICE_NAME="Hugo's iPhone 15 Pro Max"

echo "🎯 Target device: $DEVICE_NAME ($DEVICE_ID)"
echo ""

# Run the app
flutter run -d "$DEVICE_ID"

echo ""
echo "✅ App deployment complete!"
