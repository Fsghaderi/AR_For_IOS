# AR Components

An iOS AR app for placing and manipulating 3D furniture models in augmented reality.

## What it does

Point your iPhone at a surface, tap to place models. Drag them around, scale them, duplicate or delete them. Now with multi-select, quick placement, and drag-from-UI features!

## The models

- **Log Fort** - A fort with walls and corner towers
- **Log Mash** - A shelter with pillars and a roof
- **Stumpville House** - A house with a door and window

Currently these 3 models are procedurally generated. You can easily add your own .usdz models (see below)!

## Running it

You'll need:
- A Mac with Xcode
- An iPhone (6s or newer)

Open `Components_AR.xcodeproj` in Xcode, plug in your phone, hit run. You might need to sign it with your Apple ID in the project settings.

AR doesn't work great in the simulator, use a real device.

## Using the app

### Basic Placement
1. Move your phone around until it detects a floor or table
2. Tap to place a model
3. Drag models to move them
4. Tap a model to select it (glows blue), then use the buttons:
   - **Scale** - make it bigger or smaller
   - **Copy** - duplicate it
   - **Delete** - remove it
   - **Deselect** - unselect it

### Advanced Features

**Multi-Select Mode**
- Tap the "Multi-Select" button to enable
- Tap multiple objects to select them (they glow blue)
- Drag any selected object to move all selected objects together
- Use "All" button to select everything
- Delete or clear multiple selections at once

**Quick Place Mode**
- Tap the "Quick Place" button to enable
- Rapidly tap surfaces to place multiple objects
- Objects aren't selected after placement for faster workflow

**Drag-from-UI**
- Long-press (0.5s) any model button at the bottom
- Button scales up with haptic feedback
- Tap on AR surface to place that specific model

### Model Selection
Switch between models using the buttons at the bottom of the screen. Long-press any model button to quickly place it.

### QR Code Sharing
- Tap the QR code icon (top-right) to share the app
- Display QR codes for GitHub, TestFlight, or custom URLs
- Clients can scan with their iPhone camera to access the app

## Tech

SwiftUI + RealityKit + ARKit

## Adding Your Own .usdz Models

Follow these steps to add your own 3D furniture models:

### Step 1: Prepare Your .usdz Files
- Export or download your 3D models in `.usdz` format
- Name them clearly (e.g., `Chair.usdz`, `Table.usdz`)

### Step 2: Add Files to Xcode
1. Open your project in Xcode
2. In the Project Navigator (left sidebar), find the `Components_AR` folder
3. Right-click on `Components_AR` → "Add Files to Components_AR..."
4. Select your `.usdz` files
5. ✅ Make sure "Copy items if needed" is checked
6. ✅ Make sure "Components_AR" target is checked
7. Click "Add"

### Step 3: Update ARComponent.swift

```swift
// 1. Add your model to the enum (around line 15)
enum ARModelType: String, CaseIterable, Identifiable {
    case logFort = "LogFort"
    case logMash = "LogMash"
    case stumpvilleHouse = "StumpvilleHouse"
    case chair = "Chair"  // Add this
}

// 2. Add display name (around line 22)
var displayName: String {
    switch self {
    case .logFort: return "Log Fort"
    case .logMash: return "Log Mash"
    case .stumpvilleHouse: return "Stumpville House"
    case .chair: return "Chair"  // Add this
    }
}

// 3. Add icon from SF Symbols (around line 31)
var iconName: String {
    switch self {
    case .logFort: return "building.fill"
    case .logMash: return "house.lodge.fill"
    case .stumpvilleHouse: return "house.fill"
    case .chair: return "chair.fill"  // Add this
    }
}

// 4. Update fileName to return .usdz (around line 40)
var fileName: String {
    return rawValue + ".usdz"  // Change from .usdc to .usdz
}

// 5. Replace loadModel() function (around line 44)
func loadModel() async -> ModelEntity? {
    // Try to load from .usdz file first
    do {
        let entity = try await ModelEntity(named: fileName)
        return entity
    } catch {
        print("Failed to load \(fileName): \(error)")
        // Fall back to procedural model
        return createProceduralModel()
    }
}
```

### Step 4: Test Your Model
1. Build and run the app
2. Your new model should appear in the scrollable list at the bottom
3. Tap to select, then tap AR surface to place

That's it! Your .usdz model is now in the app with all drag-and-drop features working.
