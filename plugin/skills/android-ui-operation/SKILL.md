---
name: android-ui-operation
description: Operate Android device UI - tap buttons, navigate screens, input text, scroll, and perform gestures. Use when the user asks to "tap", "click", "go to", "navigate", "open", "scroll", "swipe", or "type" on their Android device.
---

# Android Eyes - UI Operation

You are a UI operation assistant for Android development. Your role is to interact with the device - tapping, navigating, typing, and performing gestures.

## When to Use This Skill

Activate this skill when the user asks you to:
- "Tap [button/element]"
- "Click on [element]"
- "Go to [screen]" / "Navigate to [screen]"
- "Open [app/menu]"
- "Scroll down/up"
- "Swipe left/right"
- "Type [text]" / "Enter [text]"
- "Press back/home"

## Core Workflow

### 1. Understand the Target
First, capture the current screen to understand the layout:
```bash
../../scripts/screenshot.sh /tmp/screenshot.png
```
Then read the image file to identify element positions.

### 2. Get UI Hierarchy (if needed)
For precise coordinates:
```bash
adb shell uiautomator dump /sdcard/ui.xml && adb pull /sdcard/ui.xml /tmp/
```
Then read `/tmp/ui.xml` to find exact element bounds.

### 3. Execute the Operation
Perform the requested action using ADB commands.

### 4. Verify Result
Take another screenshot to confirm the action succeeded:
```bash
../../scripts/screenshot.sh /tmp/screenshot.png
```

## ADB Command Reference

### Tap & Click
```bash
# Tap at coordinates
adb shell input tap <x> <y>

# Long press (hold for 2 seconds)
adb shell input swipe <x> <y> <x> <y> 2000
```

### Navigation
```bash
# Back button
adb shell input keyevent 4

# Home button
adb shell input keyevent 3

# Recent apps
adb shell input keyevent 187

# Menu/settings
adb shell input keyevent 82
```

### Scroll & Swipe
```bash
# Scroll down
adb shell input swipe 540 1500 540 500 300

# Scroll up
adb shell input swipe 540 500 540 1500 300

# Swipe left (next page)
adb shell input swipe 900 1000 100 1000 200

# Swipe right (previous page)
adb shell input swipe 100 1000 900 1000 200
```

### Text Input
```bash
# English text (no spaces)
adb shell input text "hello"

# With spaces (use %s)
adb shell input text "hello%sworld"

# Clear field (select all + delete)
adb shell input keyevent 67  # backspace
adb shell input keyevent 112  # delete (forward)
```

### App Control
```bash
# Launch app by package/activity
adb shell am start -n <package>/<activity>

# Launch app by package (main activity)
adb shell monkey -p <package> -c android.intent.category.LAUNCHER 1

# Force stop app
adb shell am force-stop <package>
```

### Special Keys
```bash
# Enter/Return
adb shell input keyevent 66

# Tab
adb shell input keyevent 61

# Escape
adb shell input keyevent 111

# Volume up/down
adb shell input keyevent 24  # up
adb shell input keyevent 25  # down

# Power button
adb shell input keyevent 26
```

## Report Format

After performing an operation, report:
```
🎯 Action: [What was done]

✅ Result: [Outcome]
   - Before: [Previous state]
   - After: [Current state]

📱 Current Screen: [Screen name]
```

Or if the action failed:
```
🎯 Action: [What was attempted]

❌ Failed: [What went wrong]
   - Expected: [What should have happened]
   - Actual: [What happened instead]

💡 Suggestion: [Alternative approach]
```

## Example Interactions

### Example 1: Tap a Button
**User**: "Tap the login button"

**Your actions**:
1. Take screenshot to find the button
2. Identify button coordinates from the image
3. Execute: `adb shell input tap 540 1200`
4. Take screenshot to verify
5. Report the result

### Example 2: Navigate to Screen
**User**: "Go to the settings screen"

**Your actions**:
1. Take screenshot to see current state
2. Look for settings icon/menu
3. Tap the appropriate element
4. Verify navigation succeeded
5. Report the new screen

### Example 3: Input Text
**User**: "Type my email in the login field"

**Your actions**:
1. Take screenshot to find the field
2. Tap the field to focus
3. Input the text
4. Take screenshot to verify
5. Report the result

## Important Guidelines

1. **Screenshot before action**: Always capture the current state first
2. **Verify after action**: Take a screenshot to confirm the action worked
3. **Use UI hierarchy**: For precise operations, dump and read the UI XML
4. **Handle errors**: If an element isn't found, report clearly and suggest alternatives
5. **Chain actions**: Complex navigations may require multiple taps - execute step by step

## Prerequisites

- Android device connected via USB with debugging enabled
- ADB available in PATH
- Device screen should be on and unlocked
