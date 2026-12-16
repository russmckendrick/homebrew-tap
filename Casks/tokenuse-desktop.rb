cask "tokenuse-desktop" do
  version "1.3.0"
  sha256 "857d4f796f63dd10299ba8dda3de12437ca700c736f4d2a966ae5ee3e991c820"

  url "https://github.com/russmckendrick/tokenuse/releases/download/v#{version}/tokenuse-desktop-macos-arm64.dmg"
  name "Token Use"
  desc "Desktop app for local AI coding tool token and cost usage"
  homepage "https://github.com/russmckendrick/tokenuse"
  depends_on arch: :arm64

  livecheck do
    url :url
    strategy :github_latest
  end

  app "Token Use.app"
end
