cask "phalanx-duel-client" do
  version "0.1.0-alpha.1"
  sha256 "964b38e39ea97b7d46d9a0aa4c7610ff4dabde15a1a9a8f0eeb7c561f848af0f"

  url "https://github.com/phalanxduel/game-swiftui/releases/download/v#{version}/PhalanxDuelClient-v#{version}-macOS.zip"
  name "Phalanx Duel"
  desc "Native macOS client for Phalanx Duel"
  homepage "https://github.com/phalanxduel/game-swiftui"

  app "PhalanxDuelClient.app"

  postflight do
    system_command "/usr/bin/xattr",
                    args: ["-cr", "#{appdir}/PhalanxDuelClient.app"],
                    sudo: false
  end

  zap trash: [
    "~/Library/Preferences/com.phalanxduel.PhalanxDuelClient.plist",
  ]

  caveats <<~EOS
    This is an ALPHA build: ad-hoc signed, not notarized by Apple, and not
    yet App Store-ready. The postflight step strips the macOS quarantine
    attribute so it launches without a manual right-click > Open bypass,
    but Gatekeeper has not independently verified this binary.

    Source: https://github.com/phalanxduel/game-swiftui
  EOS
end
