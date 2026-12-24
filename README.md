# Push2Talk

macOS 13 or later. Hold right Option to start macOS Dictation; release to finish. Automatic Enter submission is optional and off by default.

```sh
brew install --cask ut0s/push2talk/push2talk
open -a Push2Talk
```

Use the full cask name: Homebrew then trusts only this cask
(see [Tap Trust](https://docs.brew.sh/Tap-Trust)).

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
(`YYYY.MM.DD.HHMMSS`). It installs `Push2Talk@dev.app`, which can stay installed
alongside the stable app:

```sh
brew install --cask ut0s/push2talk/push2talk@dev
open -a "Push2Talk@dev"
```

Only one of the two apps can run at a time; quit one before opening the other.
Downloaded speech models are shared. Settings, permissions, and launch at login are
separate, so set up Push2Talk@dev after installing it. For the first launch, follow the
steps above with `/Applications/Push2Talk@dev.app`.

Update with `brew update && brew upgrade --cask push2talk@dev`.

## Permissions after an update

If Accessibility permission stops working after an update, re-register the app
in System Settings and restart the app.
