class ChtSh < Formula
  # Updated by .github/workflows/bump-cht-sh.yml every month.
  # The script has no real releases
  # (its own version string has been 0.0.4 since 2021)
  # so the url pins the latest commit that changed it
  # and the version is that commit's date.
  desc "Command-line client for the cheat.sh cheat sheets"
  homepage "https://github.com/chubin/cheat.sh"
  url "https://raw.githubusercontent.com/chubin/cheat.sh/0000000000000000000000000000000000000000/share/cht.sh.txt"
  version "00000000"
  sha256 "0000000000000000000000000000000000000000000000000000000000000000"
  license "MIT"

  livecheck do
    url "https://api.github.com/repos/chubin/cheat.sh/commits?path=share/cht.sh.txt&per_page=1"
    strategy :json do |json|
      json.first&.dig("commit", "committer", "date")&.slice(0, 10)&.delete("-")
    end
  end

  depends_on "rlwrap"  # line editing and history in `cht.sh --shell`

  uses_from_macos "curl"

  def install
    bin.install "cht.sh.txt" => "cht.sh"
  end

  test do
    assert_match "Usage:", shell_output("#{bin}/cht.sh --help")
  end
end
