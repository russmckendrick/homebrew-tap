cask "tokenuse-desktop" do
  version "1.7.0"
  sha256 "d19f6cb5d19e06870d17ab2e330f2e9f203b89e36fea2d6a513658f7fc935ea2"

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
