cask "gnolls" do
  # Version and sha256 are updated from So-Cool/gnolls on each release.
  version "0.0"
  sha256 "0000000000000000000000000000000000000000000000000000000000000000"

  url "https://github.com/So-Cool/gnolls/releases/download/v#{version}/Gnolls-#{version}.zip"
  name "Gnolls"
  desc "Gnolls screensaver in Swift"
  homepage "https://github.com/So-Cool/gnolls"

  depends_on macos: :ventura

  screen_saver "Gnolls.saver"

  preflight_steps do
    run "/usr/bin/xattr",
        args: ["-dr", "com.apple.quarantine", "{{staged_path}}/Gnolls.saver"]
  end

  zap trash: "~/Library/Preferences/ByHost/me.kcpr.gnolls.*.plist"
end
