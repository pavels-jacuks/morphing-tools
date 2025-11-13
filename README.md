# Morphing Tools for Autodesk 3ds Max

A collection of MAXscript tools designed to streamline morphing animation workflows in Autodesk 3ds Max.

## Description

These scripts provide essential utilities for working with morphing animations in 3ds Max:

### Features

1. **Sticky Modifier (Auto-Morph Focus Tracking)**
   - Automatically selects the morph modifier when you select a tagged object
   - Works even when the Skin modifier is above the Morph modifier in the stack
   - Ensures the morph modifier is always accessible for quick editing

2. **Reset XForm and Collapse Immediately**
   - Quickly resets XForm and collapses the modifier stack in one action
   - Saves time when cleaning up object transforms and modifier stacks
   - Works on single or multiple selected objects

## Installation

1. **Run the Script**
   - Open 3ds Max
   - Go to `Scripting` → `Run Script`
   - Navigate to and select `MorphingTool.ms`

2. **Set Up Hotkeys**
   - Go to `Customize` → `Customize User Interface` → `Keyboard` tab
   - In the category dropdown, select `Custom Tools`
   - Assign the following hotkeys:
     - **Alt+S** → `Toggle Auto-Morph Focus Tracking` (AutoMorphFocus)
     - **Alt+D** → `Reset XForm and collapse immediately` (ResetXFormCollapse)

## Usage

### Auto-Morph Focus Tracking

1. Select one or more objects that have a Morph modifier (typically as the second modifier, with Skin as the first)
2. Press **Alt+S** to tag the selected objects for tracking
3. When you select a tracked object, the morph modifier will automatically be focused in the modifier panel
4. Press **Alt+S** again on a tracked object to remove it from tracking
5. Press **Alt+S** when no objects are selected to disable tracking entirely

### Reset XForm and Collapse

1. Select one or more objects
2. Press **Alt+D** to reset XForm and collapse the modifier stack immediately

## Requirements

- Autodesk 3ds Max 2024 or later (tested on 2024)
- Objects should have a Morph modifier as the second modifier in the stack (Skin modifier typically as the first)

## License

Open Source - Feel free to use and modify as needed.

