cask "nearinfinity" do
  arch arm: "arm64", intel: "x86_64"

  version "2.4-20260616"
  sha256 arm:   "bb35bb7ede1d6d6e949a6f9c216b4eb1d95a5e446b435310021b308bb68f665a",
         intel: "bb35bb7ede1d6d6e949a6f9c216b4eb1d95a5e446b435310021b308bb68f665a"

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

  zap :not_required
end
