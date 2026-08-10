# Screenshot Resizer

A fast, beautiful, interactive terminal UI (TUI) for batch-resizing App Store
/ Play Store screenshots to dozens of iPhone, iPad, Mac, Android, Watch & TV
resolutions — with optional device mockup styles. Built with
[Dart](https://dart.dev) and [nocterm](https://pub.dev/packages/nocterm).

## Features

- 🧭 Guided, keyboard-driven wizard: folder → device types → resolutions →
  fit mode → mockup style → review → live progress → summary
- 📱 iPhone (4.7" – 6.9"), iPad (9.7" – 13"), Mac, Android Phone, Android
  Tablet, Apple Watch and Apple TV resolutions — see [Device Catalog](#device-catalog)
- 🎨 Mockup styles: Plain, Device Frame, Drop Shadow, Gradient Background
- 🖼️ Batch processing of an entire folder of screenshots at once
- ✅ Multi-select device types & resolutions, single-select fit mode/mockup
- 📐 Contain or Cover fit modes, high-quality resizing (cubic interpolation)
- 📤 Output as PNG or JPG
- 🚀 Compiles to a single native executable — no runtime required to use it

## Architecture

Built with a Domain-Driven-Design-flavored, feature-first structure:

```
lib/
  core/                  # shared theme, error types, DI, base Store, utils
  features/
    app_shell/           # main menu, help/about pages, update check
    device_catalog/      # device/resolution catalog
    image_resizer/        # the resize wizard: scanning, resizing, progress
      domain/            # enums, models (freezed), repository interfaces, usecases
      infrastructure/     # concrete repository implementations (dart:io, image package)
      presentation/       # state (Store), pages, shared widgets
```

Each feature is self-contained with its own `domain` / `infrastructure` /
`presentation` layers. State management uses a small custom `Store<S>`
(a `ValueListenable`-based observable state holder), and dependencies are
wired up with [`get_it`](https://pub.dev/packages/get_it). Data models use
[`freezed`](https://pub.dev/packages/freezed) for immutability and value
equality.

## Prerequisites

- [Dart SDK](https://dart.dev/get-dart) 3.9 or higher (no Flutter required)

## Installation & Usage

The bundled `run.sh` script handles dependency fetching, running, building,
and installing:

```bash
# Run directly from source (fetches deps on first run)
./run.sh
# equivalent to: ./run.sh run

# Compile a standalone native executable into build/
./run.sh build

# Build and install the executable onto this device (~/.local/bin by default)
./run.sh install

# Remove a previously installed executable
./run.sh uninstall

# Show all available commands
./run.sh help
```

After `./run.sh install`, run the tool from anywhere with:

```bash
screenshot-resizer
```

If `~/.local/bin` isn't already on your `PATH`, the installer prints the
line to add to your shell profile (e.g. `~/.zshrc`). To install somewhere
else, set `SCREENSHOT_RESIZER_INSTALL_DIR` before running:

```bash
SCREENSHOT_RESIZER_INSTALL_DIR=/usr/local/bin ./run.sh install
```

### Manual (without run.sh)

```bash
dart pub get
dart run bin/screenshot_resizer_tui.dart
```

## Using the App

1. From the main menu, choose **Resize Screenshots** to start the wizard
   (or **Browse Device Catalog**, **Help**, **About**).
2. Type (or paste) the path to a folder of screenshots and press `Enter`.
3. Select one or more device categories (iPhone, iPad, Mac, Android, Watch,
   TV) with `Space`, then `Enter` to continue.
4. Select one or more target resolutions for the chosen categories.
5. If you selected more than one device category, choose how fit mode &
   mockup style are configured:
   - **One config for all devices** — same fit mode/mockup style for every
     device (the classic flow).
   - **Configure each device separately** — the wizard walks through fit
     mode + mockup style once per selected device, one at a time (e.g.
     iPhone, then iPad, then Mac), so each device can have its own look.
6. Pick a fit mode — **Contain** (letterbox, keep whole image) or **Cover**
   (crop to fill).
7. Pick a mockup style — Plain, Device Frame, Drop Shadow, or Gradient
   Background — and toggle output format (PNG/JPG) with `f`.
8. Review the summary of what will be generated, then confirm to start
   processing. A live progress bar tracks completion.
9. When done, the summary screen shows success/failure counts and the
   output folder path.

### Keyboard Shortcuts

| Key       | Action                                                  |
| --------- | ------------------------------------------------------- |
| `↑` / `↓` | Move focus / navigate list                              |
| `Space`   | Toggle checkbox (multi-select steps)                    |
| `Enter`   | Confirm / continue                                      |
| `Esc`     | Go back / exit current screen                           |
| `a`       | Select all (on the resolution step)                     |
| `f`       | Toggle output format PNG/JPG (on the mockup style step) |

Resized images are written to a `resized_screenshots` folder inside the
source folder, grouped into one subfolder per device type, e.g.:

```
resized_screenshots/
  iphone/
    screenshot1_1320x2868.png
  ipad/
    screenshot1_2048x2732.png
  mac/
    screenshot1_2880x1800.png
```

Each file is named `{original_filename}_{width}x{height}.{ext}`.

## Device Catalog

<details>
<summary>iPhone</summary>

| Size | Resolution (portrait) | Known Devices             |
| ---- | --------------------- | ------------------------- |
| 6.9" | 1320 × 2868           | iPhone 16/15 Pro Max      |
| 6.7" | 1284 × 2778           | iPhone 14/13/12 Pro Max   |
| 6.5" | 1242 × 2688           | iPhone 11 Pro Max, XS Max |
| 6.1" | 1179 × 2556           | iPhone 15/14 Pro, 13/12   |
| 5.8" | 1125 × 2436           | iPhone 11 Pro, XS, X      |
| 5.5" | 1242 × 2208           | iPhone 8/7/6s Plus        |
| 4.7" | 750 × 1334            | iPhone SE, 8, 7, 6s       |

Each size is available in both portrait and landscape.

</details>

<details>
<summary>iPad</summary>

| Size  | Resolution (portrait) | Known Devices              |
| ----- | --------------------- | -------------------------- |
| 13"   | 2064 × 2752           | iPad Pro 13" (M4)          |
| 12.9" | 2048 × 2732           | iPad Pro 12.9" (all gens)  |
| 11"   | 1668 × 2388           | iPad Pro 11", iPad Air     |
| 10.9" | 1640 × 2360           | iPad Air, iPad (10th gen)  |
| 9.7"  | 1536 × 2048           | iPad (legacy), iPad mini 4 |

Each size is available in both portrait and landscape.

</details>

<details>
<summary>Mac, Android, Apple Watch & Apple TV</summary>

- **Mac** (landscape only): 27" 5K iMac, 24" 4.5K iMac, 16"/15"/14"/13"
  MacBook Pro, Standard HD, and Minimum App Store size.
- **Android Phone**: HD+, FHD+, QHD+ (portrait & landscape).
- **Android Tablet**: 10.9" (portrait & landscape).
- **Apple Watch**: 41mm, 45mm, 49mm Ultra (portrait only).
- **Apple TV**: HD, 4K (landscape only).

The full, up-to-date list is always visible in the app via **Browse Device
Catalog** on the main menu.

</details>

## Mockup Styles

| Style               | Description                                                     |
| ------------------- | --------------------------------------------------------------- |
| Plain               | Clean canvas, no decoration. Fastest to generate.               |
| Device Frame        | Rounded bezel border with a camera notch, like a device mockup. |
| Drop Shadow         | Soft drop shadow behind the screenshot for depth.               |
| Gradient Background | Smooth two-tone gradient background behind the screenshot.      |

## Fit Modes

- **Contain** — the whole screenshot is scaled to fit within the target
  resolution, preserving aspect ratio.
- **Cover** — the screenshot is scaled and cropped to completely fill the
  target resolution.

## Supported Input Formats

- PNG (`.png`)
- JPEG (`.jpg`, `.jpeg`)

## Tech Stack

- [nocterm](https://pub.dev/packages/nocterm) — terminal UI framework
- [image](https://pub.dev/packages/image) — image decoding/resizing/compositing
- [freezed](https://pub.dev/packages/freezed) — immutable data classes
- [get_it](https://pub.dev/packages/get_it) — dependency injection
- [dio](https://pub.dev/packages/dio) — HTTP client (used for the update check)

## Troubleshooting

**"No image files found"** — ensure the folder contains `.png`/`.jpg`/`.jpeg`
files.

**"Select at least one device category to continue"** — press `Space` to
check at least one item before pressing `Enter`.

**`run.sh: command not found` / permission denied** — make it executable:
`chmod +x run.sh`.

## License

MIT License - feel free to use this tool for any purpose.

## Contributing

Suggestions and improvements are welcome! Feel free to open an issue or
submit a pull request.
