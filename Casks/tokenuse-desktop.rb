cask "tokenuse-desktop" do
  version "1.5.0"
  sha256 "dae5a78ccfb09508b93fefc0feee3a30ef2e984acfab04ad0c6d02fe85ddbf74"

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
