cask "sonibar" do
  version "0.4.0"
  sha256 "89a463052b68ad2b7ab8c17f23459ecce2f432f76a37ac07bdbe2f6b76e726d0"

  url "https://github.com/russmckendrick/sonibar/releases/download/v#{version}/sonibar-macos-arm64.dmg"
  name "Sonibar"
  desc "Unofficial menu bar controller for Sonos speakers"
  homepage "https://github.com/russmckendrick/sonibar"
  depends_on arch: :arm64

  livecheck do
    url :url
    strategy :github_latest
  end

  app "Sonibar.app"

  zap trash: [
    "~/Library/Application Support/sonibar",
    "~/Library/LaunchAgents/Sonibar.plist",
  ]
end
