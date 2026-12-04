cask "gemrb@nightly" do
  version "2026-12-04,c9226a17"
  sha256 "969280c73b8a1cb38bf44aeea764d411e9484793a6b41f7eccbaf616ad7e1d38"

  url "https://downloads.sourceforge.net/project/gemrb/Buildbot%20Binaries/Apple/ARM64/gemrb-#{version.csv.first}-#{version.csv.second}.zip",
      verified: "downloads.sourceforge.net/project/gemrb/"
  name "GemRB Nightly"
  desc "Open-source reimplementation of the Infinity Engine (nightly build)"
  homepage "https://gemrb.org/"

  livecheck do
    url "https://sourceforge.net/projects/gemrb/files/Buildbot%20Binaries/Apple/ARM64/"
    regex(/gemrb[._-](\d{4}(?:-\d{2}){2})[._-]([0-9a-f]{7,})\.zip/i)
    # The folder lists newest first; max_by keeps the first (newest) build on the latest date.
    strategy :page_match do |page, regex|
      newest = page.scan(regex).max_by { |date, _| date }
      next if newest.blank?

      "#{newest[0]},#{newest[1]}"
    end
  end

  conflicts_with cask: "gemrb"
  depends_on arch: :arm64

  app "GemRB.app"
  binary "#{appdir}/GemRB.app/Contents/MacOS/GemRB", target: "gemrb"

  # The app is ad-hoc signed, not notarized; remove quarantine not to trigger Gatekeeper.
  postflight_steps do
    run "/usr/bin/xattr",
        args: ["-dr", "com.apple.quarantine", "{{appdir}}/GemRB.app"]
  end

  zap trash: [
    "~/.gemrb",
    "~/Library/Application Support/GemRB",
  ]
end
