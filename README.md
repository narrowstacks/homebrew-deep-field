# Homebrew tap for Deep Field

[Deep Field](https://github.com/narrowstacks/deep-field) draws animated, pixel-dithered space
scenes as your desktop wallpaper. This tap installs it on macOS and Linux:

```bash
brew install --cask narrowstacks/deep-field/deep-field
```

- **macOS 14 or later**: installs `DeepField.app` in Applications and the `deepfield` command.
  The app keeps updating itself; `brew upgrade --greedy` updates it too.
- **Linux (x86_64 and arm64)**: installs `deepfield`, `deepfield-wallpaper` and
  `deepfield-settings`. Start it with `deepfield-wallpaper`, turn on start at sign-in with
  `deepfield login on`, and get new versions with `brew upgrade`.

`Casks/deep-field.rb` is written by Deep Field's release workflow from
[`scripts/release/homebrew/deep-field.rb`](https://github.com/narrowstacks/deep-field/blob/main/scripts/release/homebrew/deep-field.rb).
Change it there: edits here are replaced at the next release.
