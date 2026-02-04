# Androidgent

**Your AI agent that operates Android for you.**

Tell Claude what you want done on your Android device - it will tap, swipe, type, and navigate to get it done.

## What is this?

Androidgent is an AI agent that **actually operates** your Android device. Not just looking - doing. Tell Claude what you want, and watch it happen:

- "Log in with test@example.com and go to the settings page"
- "Fill out the registration form and submit it"
- "Navigate to Settings > Display > Dark Mode and turn it on"
- "Scroll through the feed and like the first 3 posts"

Claude will take control, perform the actions, and report back when it's done.

## Why Androidgent?

| Manual Testing | Androidgent |
|----------------|-------------|
| "I'll do it myself" | "**Do it for me**" |
| Click, click, click... | One sentence command |
| Repetitive and tedious | Automated by AI |
| Human attention required | **Agent works for you** |

## Installation

### Method 1: Using --plugin-dir flag

```bash
claude --plugin-dir /path/to/androidgent
```

### Method 2: From marketplace

```bash
# Add to marketplace
/plugin add androidgent@dao0203-androidgent

# Install the plugin
/plugin install androidgent@dao0203-androidgent
```

## Quick Start

1. Install ADB and ensure it's available in your PATH
2. Connect your Android device via USB (with USB debugging enabled)
3. Start Claude with the plugin loaded
3. Tell Claude what to do:

```
You: Log in with test@example.com / password123 and go to my profile

Claude: On it!

1. Tapping email field...
2. Typing "test@example.com"...
3. Tapping password field...
4. Typing password...
5. Tapping "Login" button...
6. Waiting for home screen...
7. Tapping profile icon...

Done! You're now on the profile screen.

Current state:
   - Logged in as: test@example.com
   - Profile photo: Default avatar
   - Settings accessible via gear icon (top right)
```

## Skills

| Skill | Description | Invoked By |
|-------|-------------|------------|
| `android-ui-operation` | **Execute actions** - tap, swipe, type, navigate, scroll | User |

- `android-ui-operation`: The main skill - tells Claude to **take control and operate** your device

## Example Use Cases

### Repetitive Flows
```
"Log in, add an item to cart, and start checkout"
"Create a new account with random test data"
"Go through the onboarding flow and skip all tutorials"
```

### Testing Scenarios
```
"Try to submit the form with invalid email and show me what happens"
"Turn on dark mode and take a screenshot of the home screen"
"Log out and verify I'm back at the login screen"
```

### Development Workflow
```
"Navigate to the debug menu and enable verbose logging"
"Go to Settings > Developer Options and clear the cache"
"Open the app, trigger the crash, and show me the error dialog"
```

### Complex Interactions
```
"Swipe through the tutorial carousel and tap 'Get Started'"
"Long press on the message and select 'Delete'"
"Pull down to refresh and wait for new content to load"
```

## Prerequisites

- Android device with USB debugging enabled
- `adb` command available in PATH
- macOS or Linux

## How It Works

1. **You command** - Tell Claude what you want done in plain English
2. **Claude sees** - Takes a screenshot to understand the current state
3. **Claude acts** - Executes taps, swipes, text input via ADB
4. **Claude adapts** - Handles loading states, unexpected dialogs, errors
5. **Claude reports** - Shows you the result and final state

No test frameworks. No scripting. Just command and it's done.

```
┌─────────────┐     ┌─────────────┐     ┌─────────────┐
│   You       │────▶│   Claude    │────▶│   Android   │
│  "Do X"     │     │  AI Agent   │     │   Device    │
└─────────────┘     └──────┬──────┘     └──────┬──────┘
                          │                    │
                          │◀───── screenshot ──┤
                          │────── tap/swipe ──▶│
                          │◀───── screenshot ──┤
                          │────── input text ─▶│
                          │        ...         │
                          ▼                    ▼
                    ┌─────────────┐     ┌─────────────┐
                    │  "Done!"    │     │  Task Done  │
                    └─────────────┘     └─────────────┘
```

## Directory Structure

```
androidgent/
├── .claude-plugin/
│   └── plugin.json         # Plugin manifest
├── skills/
│   └── android-ui-operation/
│       └── SKILL.md        # UI operation skill (user-invoked)
├── scripts/
│   └── screenshot.sh       # Screenshot capture script
└── README.md
```
