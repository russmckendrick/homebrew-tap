cask "tokenuse-desktop" do
  version "1.6.0"
  sha256 "d185693f2274cfa4b5304753a6d3b26fea1f52bea73302b1bfc2947e43cc7fbf"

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
