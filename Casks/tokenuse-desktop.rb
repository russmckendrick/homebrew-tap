cask "tokenuse-desktop" do
  version "1.5.1"
  sha256 "202949f99bb19f0f4d1b1731dc4875fc6efd107f0eba3e47fc7de1ab86dd634f"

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
