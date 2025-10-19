# JumpBar Addon

A World of Warcraft 1.12.1 addon that displays a visual timing bar to help players execute precise jumps and avoid lava damage.

## Features

- **Visual Jump Timer**: A 1-second countdown bar that resets each time you jump
- **Easy Visibility**: Displays at the center-bottom of your screen by default
- **Spark Animation**: A moving spark effect that tracks your jump progress in real-time
- **Macro Support**: Can be triggered directly from in-game macros for seamless integration

## Installation

1. Extract the JumpBar folder into your `Interface\AddOns` folder
2. Restart World of Warcraft
3. The addon should appear in your AddOns list at login

## Usage

### Manual Trigger
Type `/jumpbar` in chat to reset and display the bar. This starts a fresh 1-second timer.

### Toggle Visibility
Type `/jumpbar toggle` in chat to show or hide the bar without resetting the timer.

### Macro Integration
For advanced users, you can trigger the bar directly from a macro:
```
/run JumpBar_Reset()
```

## How It Works

The JumpBar displays a 1-second countdown bar that fills from left to right. The moving spark effect helps you visually track the progress of your jump window. This is especially useful for dangerous jumping sequences over lava or other hazards where timing is critical.

## Customization

To change the bar color, edit the `JumpBarDB` values in `JumpBar.lua`:

```lua
local JumpBarDB = { r = 0.2, g = 0.6, b = 1.0 }  -- Default: blue
```

Adjust the RGB values (0.0 to 1.0) to your preference:
- `r` = Red channel
- `g` = Green channel
- `b` = Blue channel

## Requirements

- World of Warcraft 1.12.1 (Vanilla)

## Author

Created by Erik & Copilot

---

**Good luck avoiding that lava damage!**
