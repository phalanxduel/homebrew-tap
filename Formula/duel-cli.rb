class DuelCli < Formula
  desc "Interactive Go TUI client for Phalanx Duel"
  homepage "https://github.com/phalanxduel/phalanxduel"
  url "https://github.com/phalanxduel/phalanxduel/archive/refs/tags/clients/go/duel-cli/v0.1.3.tar.gz"
  sha256 "bc564950055f980059605c84645d0d360a4e677e3c9a4a53654d0ff49cffb581"
  license "AGPL-3.0-or-later"

  depends_on "go" => :build

  def install
    cd "clients/go/duel-cli" do
      system "go", "build", *std_go_args(ldflags: "-s -w")
    end
  end

  test do
    output = shell_output("#{bin}/duel-cli -h 2>&1", 2)
    assert_match "Usage of", output
  end
end
