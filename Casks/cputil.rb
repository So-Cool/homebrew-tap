cask "cputil" do
  # Version and sha256 are updated by the release workflow of So-Cool/CPUtil
  # on each release.
  version "0.0"
  sha256 "0000000000000000000000000000000000000000000000000000000000000000"

  url "https://github.com/So-Cool/CPUtil/releases/download/v#{version}/CPUtil-#{version}.zip"
  name "CPUtil"
  desc "Shows the CPU load or temperature with animated skins"
  homepage "https://github.com/So-Cool/CPUtil"

  depends_on macos: :sonoma

  app "CPUtil.app"

  postflight_steps do
    # The app is ad-hoc signed, not notarized:
    # without this, Gatekeeper refuses to open it.
    run "/usr/bin/xattr",
        args: ["-dr", "com.apple.quarantine", "{{appdir}}/CPUtil.app"]
  end

  uninstall quit: "me.kcpr.cputil"

  # The config and the skins in ~/.config/cputil are left alone:
  # they may be symlinks to a dotfiles repository.
  zap trash: "~/Library/Preferences/me.kcpr.cputil.plist"
end
