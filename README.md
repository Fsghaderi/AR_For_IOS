# AR Components

An iOS AR app for placing and manipulating 3D furniture models in augmented reality.

## What it does

Point your iPhone at a surface, tap to place models. Drag them around, scale them, duplicate or delete them. Now with multi-select, quick placement, and drag-from-UI features!

## The models

### Buildings
- **Log Fort** - A fort with walls and corner towers
- **Log Mash** - A shelter with pillars and a roof
- **Stumpville House** - A house with a door and window

### Furniture
- **Table** - Wooden table with four legs
- **Chair** - Simple chair with backrest
- **Bed** - Full bed with mattress, frame, and headboard
- **Bookshelf** - Multi-shelf bookcase
- **Lamp** - Desk lamp with glowing bulb

All models are procedurally generated - no external files needed!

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
Scroll horizontally through 8 different models at the bottom of the screen. Long-press any model to quickly place it.

### QR Code Sharing
- Tap the QR code icon (top-right) to share the app
- Display QR codes for GitHub, TestFlight, or custom URLs
- Clients can scan with their iPhone camera to access the app

## Tech

SwiftUI + RealityKit + ARKit

## Adding More Models

To add your own models, edit `ARComponent.swift`:

1. Add a new case to `ARModelType` enum
2. Add display name and SF Symbol icon
3. Implement procedural generation in `createProceduralModel()`

Example:
```swift
case myModel = "MyModel"

// In displayName:
case .myModel: return "My Model"

// In iconName:
case .myModel: return "cube.fill"

// In createProceduralModel():
case .myModel:
    // Create your 3D model using RealityKit primitives
    let material = SimpleMaterial(color: .red, roughness: 0.5, isMetallic: false)
    let box = ModelEntity(mesh: .generateBox(size: [0.1, 0.1, 0.1]), materials: [material])
    entity.addChild(box)
```
