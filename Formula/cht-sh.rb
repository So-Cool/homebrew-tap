class ChtSh < Formula
  # Updated by .github/workflows/bump-cht-sh.yml every month.
  # The script has no real releases
  # (its own version string has been 0.0.4 since 2021)
  # so the url pins the latest commit that changed it
  # and the version is that commit's date.
  desc "Command-line client for the cheat.sh cheat sheets"
  homepage "https://github.com/chubin/cheat.sh"
  url "https://raw.githubusercontent.com/chubin/cheat.sh/bae856b96329e205967c74b3803023cb2b655df9/share/cht.sh.txt"
  version "20250729"
  sha256 "e8028ab7840889854fceaa1652d9fad44d34962dc5915bef667d5d1663e88aa9"
  license "MIT"
  revision 1  # NOTE: zsh completion added; dropped on next workflow run

  livecheck do
    url "https://api.github.com/repos/chubin/cheat.sh/commits?path=share/cht.sh.txt&per_page=1"
    strategy :json do |json|
      json.first&.dig("commit", "committer", "date")&.slice(0, 10)&.delete("-")
    end
  end

  depends_on "rlwrap"  # line editing and history in `cht.sh --shell`

  uses_from_macos "curl"

  # Pinned to the same commit as the script; updated with it by the workflow.
  resource "zsh-completion" do
    url "https://raw.githubusercontent.com/chubin/cheat.sh/bae856b96329e205967c74b3803023cb2b655df9/share/zsh.txt"
    sha256 "cb1520de1037803e3f67ce2fe5d4d08521c474db08394e37a9957b94e6da9022"
  end

  def install
    bin.install "cht.sh.txt" => "cht.sh"
    resource("zsh-completion").stage do
      zsh_completion.install "zsh.txt" => "_cht"
    end
  end

  test do
    assert_match "Usage:", shell_output("#{bin}/cht.sh --help")
    assert_match "#compdef cht.sh", (zsh_completion/"_cht").read
  end
end
