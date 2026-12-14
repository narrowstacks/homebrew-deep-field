# Written by the Deep Field release workflow from scripts/release/homebrew/deep-field.rb in
# narrowstacks/deep-field. Change it there: edits here are replaced at the next release.
cask "deep-field" do
  arch arm: "arm64", intel: "x86_64"

  version "0.5.1"
  sha256 arm:          "c0475e85770f99eb8b6b6a5fdc7728bc8dd5ac8e852fac2d4318bbe241328397",
         intel:        "c0475e85770f99eb8b6b6a5fdc7728bc8dd5ac8e852fac2d4318bbe241328397",
         arm64_linux:  "aa60dab2667bc3daa3bdcb0434c5cade2800b2abecb5da10de773ec8107fd969",
         x86_64_linux: "e4ed64edd44c6478b1067f7b3d00b7b8d87f7a79318031981abc0ce73aa2a753"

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
