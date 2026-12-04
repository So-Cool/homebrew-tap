cask "gemrb" do
  version "0.9.5,2026-03-23"
  sha256 "4e3368b2e31cbd551faeb775d91c304db48f184b10492ef767623c3c8cf7cab2"

  url "https://downloads.sourceforge.net/project/gemrb/Buildbot%20Binaries/Apple/ARM64/gemrb-#{version.csv.second}-v#{version.csv.first}.zip",
      verified: "downloads.sourceforge.net/project/gemrb/"
  name "GemRB"
  desc "Open-source reimplementation of the Infinity Engine"
  homepage "https://gemrb.org/"

  livecheck do
    url "https://sourceforge.net/projects/gemrb/files/Buildbot%20Binaries/Apple/ARM64/"
    regex(/gemrb[._-](\d{4}(?:-\d{2}){2})[._-]v(\d+(?:\.\d+)+)\.zip/i)
    strategy :page_match do |page, regex|
      page.scan(regex).map { |date, ver| "#{ver},#{date}" }
    end
  end

  conflicts_with cask: "gemrb@nightly"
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
