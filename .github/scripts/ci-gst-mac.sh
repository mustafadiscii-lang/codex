#!/bin/bash
set -euo pipefail

# Function to fetch and install a package
fetch_pkg() {
    local name="$1"
    local sha="$2"
    local path="$RUNNER_TEMP/$name"

    # Download the package
    curl -fSL --retry 3 "https://gstreamer.freedesktop.org/data/pkg/osx/1.28.2/$name" -o "$path"

    # Verify the SHA-256 checksum
    shasum -a 256 -c - <<< "$sha  $path"

    # Install the package
    sudo installer -pkg "$path" -target /
}

# Fetch and install GStreamer packages
fetch_pkg "gstreamer-1.0-1.28.2-universal.pkg" "964ff693002aaa69b2908f79967609b424ddc61210849e1afe5e8d8810f68b91"
fetch_pkg "gstreamer-1.0-devel-1.28.2-universal.pkg" "810ad1b7fb25cb90aab00d1c0469a46119f5ede9d7df2b746a102895832b27d6"

# Set environment variables
export PKG_CONFIG_PATH="/Library/Frameworks/GStreamer.framework/Versions/1.0/lib/pkgconfig"
export PKG_CONFIG_ALLOW_CROSS=1

# Verify the installation
pkg-config --atleast-version=1.28 gstreamer-1.0
