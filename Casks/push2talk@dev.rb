cask "push2talk@dev" do
  version "2026.12.24.035234"
  sha256 "a6f220886e86db4b7ff6a80025b507693a326bcd0c86798df207c2e4b288cee8"

  url "https://github.com/ut0s/homebrew-push2talk/releases/download/v#{version}/Push2Talk-#{version}.zip"
  name "Push2Talk@dev"
  desc "Hold right Option to use macOS Dictation, release to finish, with optional Enter submission"
  homepage "https://github.com/ut0s/homebrew-push2talk"

  livecheck do
    skip "Development prerelease"
  end

  depends_on macos: :ventura
  on_arm do
    on_sonoma :or_newer do
      depends_on formula: "uv"
    end
  end

  app "Push2Talk@dev.app"

  zap trash: "~/Library/Preferences/com.ut0s.Push2Talk.dev.plist"

  caveats do
    <<~EOS
      First launch:
        open "#{appdir}/Push2Talk@dev.app"

      macOS may block apps that have not been notarized by Apple.
      Only if you trust the source, verify the app signature first:
        codesign --verify --deep --strict --verbose=2 "#{appdir}/Push2Talk@dev.app"
      Only after verification succeeds, remove quarantine and launch the app:
        xattr -dr com.apple.quarantine "#{appdir}/Push2Talk@dev.app"
        open "#{appdir}/Push2Talk@dev.app"
      Signature verification does not establish the developer's identity.
      If verification fails, obtain a fresh copy before proceeding.

      Setup after launch:
        1. Enable Dictation in System Settings > Keyboard > Dictation.
        2. Set the Dictation shortcut to press right Command twice.
           If you use another shortcut, select the matching one in Push2Talk@dev.
        3. Allow Push2Talk@dev in System Settings > Privacy & Security > Accessibility.
           If key monitoring cannot start, also check Input Monitoring.
        4. Complete initial setup and recheck permissions in Push2Talk@dev's settings.
           Restart Push2Talk@dev if permission changes are not reflected.

      To dictate, focus a text field, hold right Option, and speak; release to finish.
      Automatic Enter submission is off by default.
      Show these instructions again: brew info --cask ut0s/push2talk/push2talk@dev
    EOS
  end
end
