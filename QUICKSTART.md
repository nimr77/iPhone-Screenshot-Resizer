# Quick Start Guide

Get started with Screenshot Resizer in a few steps!

## 🚀 Quick Start

### 1. Run It

```bash
cd /path/to/Screenshot-Resizer
./run.sh
```

The script will automatically fetch Dart dependencies (first run only) and
launch the terminal UI.

Prefer a compiled binary you can call from anywhere?

```bash
./run.sh install
screenshot-resizer
```

### 2. Start the Wizard

From the main menu, pick **Resize Screenshots**, then type (or paste) the
path to your screenshots folder and press `Enter`.

```
Enter the path to the folder containing screenshots: /path/to/your/screenshots
```

### 3. Select Device Types & Resolutions

Use your keyboard to select what you need:

- `↑` / `↓` to navigate
- `Space` to select/unselect
- `Enter` to confirm and move to the next step

```
   [x] iPhone  ·  Apple
   [ ] iPad  ·  Apple
   [ ] Mac  ·  Mac
```

Then pick specific target resolutions the same way, `a` to select all.

### 4. Pick Fit Mode & Mockup Style

Choose **Contain** or **Cover** for fitting, then a mockup style (Plain,
Device Frame, Drop Shadow, Gradient Background). Press `f` to toggle the
output format between PNG and JPG.

### 5. Review & Process

Confirm the summary to kick off processing — a live progress bar shows
completion, then a summary screen reports success/failure counts.

### 6. Done! ✅

Your resized screenshots will be in:

```
/path/to/your/screenshots/resized_screenshots/
```

## 📱 Common Use Cases

### App Store Submission (Portrait Only)

Select device type **iPhone**, then resolutions:

- iPhone 6.5" - Portrait (1242 × 2688)
- iPhone 6.7" - Portrait (1284 × 2778)

### App Store Submission (With Landscape)

Select both portrait and landscape variants for the same sizes above.

### Legacy Support

Also include the 5.5" and 4.7" iPhone sizes.

## 🆘 Need Help?

### "Permission denied" error

```bash
chmod +x run.sh
```

### Start fresh

```bash
rm -rf .dart_tool build/
./run.sh
```

### See all run.sh commands

```bash
./run.sh help
```

## 💡 Pro Tips

1. **High-Quality Sources**: Use screenshots larger than your target resolution for best results
2. **Batch Processing**: Put all your screenshots in one folder and process them all at once
3. **Naming Convention**: Output files include dimensions in the filename for easy identification
4. **Mockup Styles**: Use Device Frame or Drop Shadow for more polished App Store listing images

## 📖 More Information

For detailed documentation, see [README.md](README.md)
