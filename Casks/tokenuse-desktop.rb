cask "tokenuse-desktop" do
  version "1.4.0"
  sha256 "8c121b1bb6fbf54d09b231355015c0307ca5e61da08e8306cf6592618fb88479"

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
