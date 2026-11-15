cask "sonibar" do
  version "0.2.0"
  sha256 "5a89a4e4c3aacccaf5bdabe69357db6212ec953c117b2355da3da59d6305a353"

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
