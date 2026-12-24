# ScreenSlayer

A lightweight, native macOS desktop companion featuring a 2D chibi **Tanjiro Kamado** (*Demon Slayer*) who chases your mouse pointer across displays with Water Breathing FX, Gravity Mode physics, and strictly read-only climbing across app windows and UI elements.

## Install (macOS 14+)

### Option 1: Homebrew (Recommended)

Installs cleanly into `/Applications/ScreenSlayer.app` and **preserves Accessibility permissions across updates**:

```bash
# Install
brew install --cask ankit-Kumar-4/screenslayer/screenslayer

# Update anytime
brew update && brew upgrade --cask screenslayer
```

*(Because ScreenSlayer is distributed free without Apple notarization, if macOS shows an unverified-developer warning on launch, allow it in **System Settings → Privacy & Security → Open Anyway**.)*

### Option 2: Direct Download (`.dmg`)

1. Download the latest `ScreenSlayer-<version>.dmg` from [Releases](https://github.com/ankit-Kumar-4/homebrew-screenslayer/releases).
2. Open the `.dmg` and drag **ScreenSlayer.app** into **Applications**.
3. On first launch, if macOS displays an unverified-developer prompt, open **System Settings → Privacy & Security** and click **Open Anyway**.
4. To update later, replace `/Applications/ScreenSlayer.app` with the new version.

## Features

- **Native macOS Overlay:** Lightweight Swift/AppKit `NSPanel` that floats above windows across Spaces and full-screen apps without stealing focus or blocking clicks.
- **Gravity Mode & UI Climbing:** Jump, climb, mantle, wall-jump, and zig-zag across app windows, **side panels**, **menus & popovers**, **chat boxes**, and **popup notifications** (strictly read-only geometry — never clicks, types, or reads text).
- **Lively Physics:** Ride moving windows, stumble on sudden jerks/stops, launch on upward lifts, and catch & slide down walls when thrown.
- **Customization:** Adjust speed, size, stamina, Water Breathing FX, Ghost Mode (click-through), per-category UI climbing toggles, and custom character packs via the menu bar icon.

## Accessibility Permission (Optional)

App windows and OS menus work out of the box. To also enable climbing on **side panels**, **chat boxes**, in-app **menus/popovers**, and **popup notifications**:

1. Open **Menu Bar → Customize…**, enable **Gravity Mode**, and click **Enable…**.
2. Toggle **ScreenSlayer** ON in **System Settings → Privacy & Security → Accessibility**.

Because all releases share the same signing certificate, you only need to grant this permission **once**.

## Uninstall

```bash
brew uninstall --cask screenslayer
# Or remove settings & custom character data too:
brew uninstall --cask --zap screenslayer
```
