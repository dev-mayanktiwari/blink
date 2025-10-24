# BLINK

A lightweight macOS menu bar app for storing and quickly copying key-value pairs like API keys, user IDs, emails, and more.

## Features

- **Menu Bar Integration** - Lives in your macOS menu bar for quick access
- **Add/Edit/Delete Entries** - Easily manage your key-value pairs
- **One-Click Copy** - Copy any value to clipboard with visual confirmation
- **Persistent Storage** - All entries are saved locally using UserDefaults
- **Launch at Login** - Optional auto-start with macOS
- **Clean, Native UI** - Simple and lightweight design that matches macOS style

## Building the App

### Requirements

- macOS 13.0 or later
- Xcode 15.0 or later
- Swift 5.0

### Build Instructions

1. **Open the Project**
   ```bash
   cd /Users/mayanktiwarl/Documents/personal/blink
   open Blink.xcodeproj
   ```

2. **Build in Xcode**
   - Select the "Blink" scheme in the toolbar
   - Choose "My Mac" as the destination
   - Press `Cmd+B` to build, or `Cmd+R` to build and run

3. **Run the App**
   - Press `Cmd+R` in Xcode, or
   - Build the app and find it in `DerivedData`, then copy to your Applications folder

### Alternative: Build from Command Line

```bash
cd /Users/mayanktiwarl/Documents/personal/blink
xcodebuild -project Blink.xcodeproj -scheme Blink -configuration Release build
```

The built app will be in the build output directory.

## Usage

### First Launch

1. After launching, you'll see a bolt icon (⚡) in your menu bar
2. Click the icon to open the BLINK panel
3. Click the **+** button to add your first entry

### Adding Entries

1. Click the **+** button in the top-right corner
2. Enter a **Label** (e.g., "API Key", "User ID")
3. Enter the **Value** (the actual key, ID, or text)
4. Press **Return** or click **Add**

### Copying Values

- Click the **Copy** button next to any entry
- You'll see "Copied!" confirmation
- The value is now in your clipboard, ready to paste

### Editing Entries

- Click the pencil (✏️) icon next to any entry
- Modify the label or value
- Press **Return** or click **Save**

### Deleting Entries

- Click the trash (🗑️) icon next to any entry to delete it

### Launch at Login

- Toggle the **Launch at Login** switch at the top of the panel
- When enabled, BLINK will start automatically when you log in to macOS

### Quitting the App

- Click the **X** button in the top-right corner of the panel

## Project Structure

```
Blink/
├── Blink/
│   ├── BlinkApp.swift              # Main app entry point & menu bar setup
│   ├── Models/
│   │   └── BlinkEntry.swift        # Data model for entries
│   ├── Services/
│   │   ├── StorageManager.swift    # UserDefaults storage manager
│   │   └── LaunchAtLoginManager.swift  # Auto-launch functionality
│   ├── Views/
│   │   ├── ContentView.swift       # Main panel view
│   │   ├── EntryRow.swift          # Individual entry row
│   │   ├── AddEntryView.swift      # Add new entry sheet
│   │   └── EditEntryView.swift     # Edit entry sheet
│   ├── Assets.xcassets/            # App assets
│   └── Blink.entitlements          # App permissions
└── Blink.xcodeproj/                # Xcode project file
```

## Technical Details

- **Framework**: SwiftUI + AppKit
- **Storage**: UserDefaults (local, persistent)
- **Minimum macOS**: 13.0
- **Architecture**: MV pattern with ObservableObject managers
- **Bundle ID**: `com.blink.app`

## Keyboard Shortcuts

When adding/editing entries:
- **Return** - Save entry
- **Escape** - Cancel

## Privacy

All data is stored locally on your Mac using UserDefaults. No data is sent to any server or cloud service. BLINK is completely offline and private.

## Customization

You can customize the app icon by:
1. Opening `Blink/Assets.xcassets/AppIcon.appiconset` in Xcode
2. Adding your own icon images in various sizes
3. Rebuilding the app

## License

This project is provided as-is for personal use.

---

Made with ⚡ by BLINK
