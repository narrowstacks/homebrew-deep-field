# Written by the Deep Field release workflow from scripts/release/homebrew/deep-field.rb in
# narrowstacks/deep-field. Change it there: edits here are replaced at the next release.
cask "deep-field" do
  arch arm: "arm64", intel: "x86_64"

  version "0.5.2"
  sha256 arm:          "85e0a8e934bef8e9009b0bbf5959a2b369d8f9a75b838b64d5afeeec72be8f1c",
         intel:        "85e0a8e934bef8e9009b0bbf5959a2b369d8f9a75b838b64d5afeeec72be8f1c",
         arm64_linux:  "c0ce55207a13cc1ddc1bbf387fb326c4f974da1c7fd24ea9baa892eb76eeb41f",
         x86_64_linux: "8101b64d593dfe3ec5d46eed9d7983b6a7ee519da3d14f86253b463d30bf5564"

  on_macos do
    # one universal DMG for both architectures
    url "https://github.com/narrowstacks/deep-field/releases/download/v#{version}/DeepField.dmg"
  end
  on_linux do
    url "https://github.com/narrowstacks/deep-field/releases/download/v#{version}/DeepField-#{version}-Linux-#{arch}.tar.gz"
  end

  name "Deep Field"
  desc "Animated, pixel-dithered space scenes as the desktop wallpaper"
  homepage "https://deepfield.narrowstacks.dev/"

  livecheck do
    url :url
    strategy :github_latest
  end

  on_macos do
    depends_on macos: :sonoma

    # Sparkle updates the app in place, so brew leaves it to Sparkle unless asked (--greedy)
    auto_updates true

    app "DeepField.app"
    binary "#{appdir}/DeepField.app/Contents/MacOS/DeepField", target: "deepfield"

    uninstall quit: "com.narrowstacks.DeepField"

    zap trash: [
      "~/Library/Application Support/DeepField",
      "~/Library/Caches/com.narrowstacks.DeepField",
      "~/Library/Caches/DeepField",
      "~/Library/HTTPStorages/com.narrowstacks.DeepField",
      "~/Library/Logs/DeepField",
      "~/Library/Preferences/com.narrowstacks.DeepField.plist",
    ]
  end
  on_linux do
    # the three programs find each other and the Earth maps beside them in the unpacked folder
    binary "DeepField-#{version}-Linux-#{arch}/deepfield"
    binary "DeepField-#{version}-Linux-#{arch}/deepfield-wallpaper"
    binary "DeepField-#{version}-Linux-#{arch}/deepfield-settings"

    zap trash: [
      "~/.cache/deepfield",
      "~/.config/autostart/deepfield.desktop",
      "~/.config/deepfield",
      "~/.local/share/plasma/wallpapers/org.deepfield.wallpaper",
      "~/.local/state/deepfield",
    ]
  end

  caveats <<~EOS
    Start Deep Field with:
      deepfield-wallpaper
    To start it when you sign in:
      deepfield login on
  EOS
end
