cask "sonibar" do
  version "0.3.0"
  sha256 "bbad4afdeb3e2ae588094ecb9af5c33f61a2849dcb758a1e10d094bb0b1c81e7"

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
