class DuelCli < Formula
  desc "Interactive Go TUI client for Phalanx Duel"
  homepage "https://github.com/phalanxduel/phalanxduel"
  url "https://github.com/phalanxduel/phalanxduel/archive/refs/tags/clients/go/duel-cli/v0.1.1.tar.gz"
  sha256 "f3ce09e9f58fae7d9fae18621b90b5193a798025a1bdf43eb7e24cdc876d809a"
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
