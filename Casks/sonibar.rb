cask "sonibar" do
  version "0.1.0"
  sha256 "2b9d3b5d295d924325dcc326dfec318e3d8dde3a0177d975b55612aec48b39ed"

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
