cask "eeditor" do
  # Version and sha256 are updated by the release workflow of So-Cool/EEditor
  # on each release.
  version "0.1"
  sha256 "8b37c8234d8291f051a4750ecaa70c6eacd4277268e77b700066edb209dce751"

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
