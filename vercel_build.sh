#!/bin/bash

# Clone Flutter SDK (stable branch) if not already cached
if [ ! -d "flutter" ]; then
  git clone https://github.com/flutter/flutter.git -b stable --depth 1
fi

# Add Flutter to PATH
export PATH="$PATH:`pwd`/flutter/bin"

# Enable web and build the release bundle
flutter config --enable-web
flutter pub get
flutter build web --release