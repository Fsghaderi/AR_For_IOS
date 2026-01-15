# How to Add Your Own .usdz Models - Step by Step Guide

This guide shows you exactly how to add your own 3D furniture models (.usdz files) to the AR app.

## What You Need

- Your 3D models in `.usdz` format
- Xcode installed on your Mac
- 5-10 minutes

## Step-by-Step Instructions

### Step 1: Get Your .usdz Files Ready

Your models must be in `.usdz` format. If you have `.obj`, `.fbx`, or other formats:

**Option A: Use Apple's Reality Converter (Free)**
1. Download from: https://developer.apple.com/augmented-reality/tools/
2. Drag your model file into Reality Converter
3. Export as `.usdz`

**Option B: Use Blender (Free)**
1. Import your model
2. File → Export → USD (.usdz)

**Option C: Download Free Models**
- Sketchfab: https://sketchfab.com/3d-models?features=downloadable&sort_by=-likeCount
- Apple's AR Quick Look Gallery: https://developer.apple.com/augmented-reality/quick-look/

---

### Step 2: Add .usdz Files to Xcode Project

1. **Open the project in Xcode**
   ```bash
   cd /path/to/AR_For_IOS
   open Components_AR.xcodeproj
   ```

2. **Locate the Components_AR folder**
   - Look in the left sidebar (Project Navigator)
   - You should see: `Components_AR` → `ARComponent.swift`, `ContentView.swift`, etc.

3. **Add your .usdz files**
   - Right-click on `Components_AR` folder
   - Select "Add Files to 'Components_AR'..."
   - Browse to your .usdz files (e.g., `Chair.usdz`, `Table.usdz`)
   - **IMPORTANT CHECKBOXES:**
     - ✅ "Copy items if needed" - CHECK THIS!
     - ✅ "Components_AR" under "Add to targets" - CHECK THIS!
   - Click "Add"

4. **Verify files were added**
   - You should now see your .usdz files in the Project Navigator
   - They should be at the same level as other files
   - If you see a folder reference instead of blue file icons, you did it wrong - delete and try again

---

### Step 3: Update ARComponent.swift

Open `Components_AR/ARComponent.swift` and make these changes:

#### 3.1 Add Your Model to the Enum (Line ~15)

```swift
enum ARModelType: String, CaseIterable, Identifiable {
    case logFort = "LogFort"
    case logMash = "LogMash"
    case stumpvilleHouse = "StumpvilleHouse"

    // ADD YOUR MODELS HERE - use the filename WITHOUT .usdz extension
    case chair = "Chair"        // If your file is Chair.usdz
    case table = "Table"        // If your file is Table.usdz
    case sofa = "Sofa"          // If your file is Sofa.usdz
```

**Important:** The case name and string value should match your filename (without .usdz)

#### 3.2 Add Display Names (Line ~22)

```swift
var displayName: String {
    switch self {
    case .logFort: return "Log Fort"
    case .logMash: return "Log Mash"
    case .stumpvilleHouse: return "Stumpville House"

    // ADD YOUR DISPLAY NAMES (what users see in the app)
    case .chair: return "Chair"
    case .table: return "Dining Table"
    case .sofa: return "Sofa"
    }
}
```

#### 3.3 Add Icons (Line ~31)

Choose icons from SF Symbols. Find icons at: https://developer.apple.com/sf-symbols/

```swift
var iconName: String {
    switch self {
    case .logFort: return "building.fill"
    case .logMash: return "house.lodge.fill"
    case .stumpvilleHouse: return "house.fill"

    // ADD YOUR ICONS (SF Symbol names)
    case .chair: return "chair.fill"
    case .table: return "table.furniture.fill"
    case .sofa: return "sofa.fill"
    }
}
```

**Popular SF Symbol icons for furniture:**
- `chair.fill` - Chair
- `table.furniture.fill` - Table
- `sofa.fill` - Sofa
- `bed.double.fill` - Bed
- `lamp.desk.fill` - Lamp
- `books.vertical.fill` - Bookshelf
- `cabinet.fill` - Cabinet
- `tv.fill` - TV

---

### Step 4: Build and Test

1. **Connect your iPhone** to your Mac via cable

2. **Select your device** in Xcode
   - Top bar: Click device dropdown (next to play button)
   - Select your iPhone (not "Any iOS Device")

3. **Build and Run**
   - Click the ▶️ Play button, or press ⌘R
   - Xcode will build and install on your iPhone

4. **Test your model**
   - Move your phone around to detect a surface
   - Scroll to find your new model in the bottom toolbar
   - Tap to select it
   - Tap on the AR surface to place it
   - Try dragging, scaling, copying!

---

## Troubleshooting

### "Could not load [ModelName].usdz"

**Check Console Logs:**
1. In Xcode, open the Debug console (⌘⇧Y)
2. Look for messages like "⚠️ Could not load Chair.usdz"

**Common fixes:**
- ✅ Verify the filename in code matches your actual file (case-sensitive!)
- ✅ Check that .usdz file is in Project Navigator
- ✅ Confirm "Components_AR" target is checked for the file
- ✅ Clean build: Product → Clean Build Folder (⌘⇧K)
- ✅ Try rebuilding

### Model appears but looks wrong

**Scale issues:**
- .usdz models might be too big or too small
- Use the scale buttons in the app to adjust
- Or edit your .usdz file to fix the scale permanently

**Material/texture issues:**
- Textures might not be embedded in .usdz
- Re-export with "bake textures" option enabled
- Or use Reality Converter to fix textures

### Model doesn't appear in list

- Check that you added the case to the enum
- Verify all three switch statements (displayName, iconName) include your model
- Make sure enum case name matches the string value

### File not found in Xcode

- Delete the reference from Xcode
- Right-click → "Add Files to 'Components_AR'..." again
- **Make sure "Copy items if needed" is checked**

---

## Example: Adding a Chair Model

Let's say you have `ModernChair.usdz`:

```swift
// 1. Add to enum
case modernChair = "ModernChair"

// 2. Add display name
case .modernChair: return "Modern Chair"

// 3. Add icon
case .modernChair: return "chair.fill"
```

That's it! Build and run, your chair will appear in the app.

---

## Tips & Best Practices

### Model Optimization
- Keep .usdz files under 10MB each for better performance
- Reduce polygon count for complex models
- Bake textures when possible

### Naming Conventions
- Use PascalCase for filenames: `DiningTable.usdz` ✅
- No spaces: `Modern Chair.usdz` ❌ → `ModernChair.usdz` ✅
- No special characters: `Chair_v2.usdz` ❌ → `ChairV2.usdz` ✅

### Finding Quality Models
- Apple AR Quick Look Gallery (free, optimized for AR)
- Sketchfab (filter by "Downloadable" and "AR/VR ready")
- Poly Haven (free, convert to .usdz)
- CGTrader, TurboSquid (paid, high quality)

---

## Need More Help?

- Check the console logs in Xcode (⌘⇧Y)
- Look for error messages starting with "⚠️" or "❌"
- The app will fall back to procedural generation if .usdz loading fails
- Open an issue on GitHub: https://github.com/Fsghaderi/AR_For_IOS/issues

Happy modeling! 🎨
