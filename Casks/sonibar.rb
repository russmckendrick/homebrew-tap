cask "sonibar" do
  version "0.5.0"
  sha256 "90b1b68c78c359cf25438225ad70e9ed7eb6eed82226f1ed1ecec4218c30c141"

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
