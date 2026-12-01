cask "eeditor" do
  # Version and sha256 are updated by the release workflow of So-Cool/EEditor
  # on each release.
  version "0.0"
  sha256 "0000000000000000000000000000000000000000000000000000000000000000"

  url "https://github.com/So-Cool/EEditor/releases/download/v#{version}/EEditor-#{version}.zip"
  name "EEditor"
  desc "Save-game editor for Infinity Engine Enhanced Editions (BG & SoD, BG2, IWD, PST)"
  homepage "https://github.com/So-Cool/EEditor"

  depends_on macos: :sonoma

  app "EEditor.app"

  postflight_steps do
    # The app is ad-hoc signed, not notarized:
    # without this, Gatekeeper refuses to open it.
    run "/usr/bin/xattr",
        args: ["-dr", "com.apple.quarantine", "{{appdir}}/EEditor.app"]
  end

  uninstall quit: "me.kcpr.EEditor"

  zap trash: [
    "~/Library/Preferences/me.kcpr.EEditor.plist",
    "~/Library/Saved Application State/me.kcpr.EEditor.savedState",
  ]
end
