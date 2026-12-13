# Written by the Deep Field release workflow from scripts/release/homebrew/deep-field.rb in
# narrowstacks/deep-field. Change it there: edits here are replaced at the next release.
cask "deep-field" do
  arch arm: "arm64", intel: "x86_64"

  version "0.5.0"
  sha256 arm:          "daf790edc982f964ab9b16f0b305ca5a32716658a4a8f3ef5f002b90823e3b8a",
         intel:        "daf790edc982f964ab9b16f0b305ca5a32716658a4a8f3ef5f002b90823e3b8a",
         arm64_linux:  "3624a05c43a414453e69820f13894995add4899b91970ec1dd7a4a310e785ee3",
         x86_64_linux: "b65032b96d3cc01a942f91dabc5306e3ccb9aa42ead16aa35cfe2d9f4c8acfd4"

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
