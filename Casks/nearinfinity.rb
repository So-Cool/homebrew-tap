cask "nearinfinity" do
  arch arm: "arm64", intel: "x86_64"

  version "v0.0-00000000"
  sha256 arm:   "0000000000000000000000000000000000000000000000000000000000000000",
         intel: "0000000000000000000000000000000000000000000000000000000000000000"

  url "https://github.com/Argent77/NearInfinity/releases/download/v#{version}/NearInfinity-macos-#{arch}-#{version.tr("-", ".")}.pkg"
  name "Near Infinity"
  desc "Browser and editor for Infinity Engine game resources"
  homepage "https://github.com/Argent77/NearInfinity"

  livecheck do
    url :url
    regex(/^v?(\d+(?:\.\d+)+-\d+)$/i)
    strategy :github_latest
  end

  depends_on :macos

  pkg "NearInfinity-macos-#{arch}-#{version.tr("-", ".")}.pkg"

  uninstall pkgutil: "org.infinity"
end
