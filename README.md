# Push2Talk

macOS 13 or later. Hold right Option to start macOS Dictation; release to finish. Automatic Enter submission is optional and off by default.

```sh
brew tap ut0s/push2talk
brew install --cask push2talk
open -a Push2Talk
```

Enable Dictation in System Settings → Keyboard and set its shortcut to right Command twice.
Grant Push2Talk Accessibility permission and complete setup in the menu bar.
The app settings support other double-press Dictation shortcuts.

On Apple Silicon with macOS 14 or later, Homebrew installs `uv` as a dependency for
setting up the optional Whisper and Qwen3-ASR engines.

## First launch

Ad-hoc builds are not notarized by Apple and macOS may block downloaded copies.
For a copy from a source you trust, verify its signature first:

```sh
codesign --verify --deep --strict --verbose=2 /Applications/Push2Talk.app
```

Only after verification succeeds, remove quarantine from this app and launch it:

```sh
xattr -dr com.apple.quarantine /Applications/Push2Talk.app
open -a Push2Talk
```

If verification fails, obtain a fresh copy before proceeding.
Developer ID signed and notarized builds do not normally need this step.

## Update

```sh
brew update
brew upgrade --cask push2talk
```

## Development builds

`push2talk@dev` provides prerelease snapshots versioned by UTC build time
(`YYYY.MM.DD.HHMMSS`). It installs the same Push2Talk.app and shares its settings,
so uninstall the stable cask first:

```sh
brew uninstall --cask push2talk
brew install --cask ut0s/push2talk/push2talk@dev
```

Update with `brew update && brew upgrade --cask push2talk@dev`.
To return to the stable version:

```sh
brew uninstall --cask push2talk@dev
brew install --cask ut0s/push2talk/push2talk
```

If Accessibility permission stops working after an update, re-register Push2Talk
in System Settings and restart the app.
