#!/bin/bash

# Screenshot Resizer - build / run / install helper for the Dart (nocterm) TUI.
#
# Usage:
#   ./run.sh            Fetch deps (if needed) and run the app from source
#   ./run.sh run         Same as above
#   ./run.sh build        Compile a standalone native executable into build/
#   ./run.sh install     Build, then install the executable onto this device
#   ./run.sh uninstall    Remove a previously installed executable
#   ./run.sh help          Show this message

set -e  # Exit on error

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$SCRIPT_DIR"

APP_NAME="screenshot-resizer"
ENTRYPOINT="bin/screenshot_resizer_tui.dart"
BUILD_DIR="build"
BUILD_OUTPUT="$BUILD_DIR/$APP_NAME"
INSTALL_DIR="${SCREENSHOT_RESIZER_INSTALL_DIR:-$HOME/.local/bin}"

print_header() {
    echo "================================"
    echo "Screenshot Resizer"
    echo "================================"
    echo ""
}

require_dart() {
    if ! command -v dart &> /dev/null; then
        echo "Error: Dart SDK is not installed."
        echo "Install it from https://dart.dev/get-dart"
        exit 1
    fi
}

fetch_dependencies() {
    if [ ! -d ".dart_tool" ]; then
        echo "Fetching dependencies..."
        dart pub get
        echo ""
    fi
}

cmd_run() {
    print_header
    require_dart
    fetch_dependencies
    echo "Starting screenshot resizer..."
    echo ""
    exec dart run "$ENTRYPOINT"
}

cmd_build() {
    print_header
    require_dart
    fetch_dependencies
    mkdir -p "$BUILD_DIR"
    echo "Compiling native executable..."
    dart compile exe "$ENTRYPOINT" -o "$BUILD_OUTPUT"
    echo "✓ Built $BUILD_OUTPUT"
}

cmd_install() {
    cmd_build
    echo ""
    mkdir -p "$INSTALL_DIR"
    cp "$BUILD_OUTPUT" "$INSTALL_DIR/$APP_NAME"
    chmod +x "$INSTALL_DIR/$APP_NAME"
    echo "✓ Installed to $INSTALL_DIR/$APP_NAME"

    case ":$PATH:" in
        *":$INSTALL_DIR:"*)
            echo ""
            echo "Run it from anywhere with: $APP_NAME"
            ;;
        *)
            echo ""
            echo "Note: $INSTALL_DIR is not on your PATH."
            echo "Add this to your shell profile (e.g. ~/.zshrc):"
            echo "  export PATH=\"$INSTALL_DIR:\$PATH\""
            ;;
    esac
}

cmd_uninstall() {
    if [ -f "$INSTALL_DIR/$APP_NAME" ]; then
        rm -f "$INSTALL_DIR/$APP_NAME"
        echo "✓ Removed $INSTALL_DIR/$APP_NAME"
    else
        echo "Nothing installed at $INSTALL_DIR/$APP_NAME"
    fi
}

cmd_help() {
    cat <<EOF
Usage: ./run.sh [command]

Commands:
  run         Fetch deps (if needed) and run the app from source (default)
  build       Compile a standalone native executable into $BUILD_DIR/
  install     Build, then install the executable to \$SCREENSHOT_RESIZER_INSTALL_DIR
              (defaults to $HOME/.local/bin) so it can be run as '$APP_NAME'
  uninstall   Remove a previously installed executable
  help        Show this message
EOF
}

case "${1:-run}" in
    run) cmd_run ;;
    build) cmd_build ;;
    install) cmd_install ;;
    uninstall) cmd_uninstall ;;
    help|-h|--help) cmd_help ;;
    *)
        echo "Unknown command: $1"
        echo ""
        cmd_help
        exit 1
        ;;
esac

