cask "tokenuse-desktop" do
  version "1.4.1"
  sha256 "a284ac0add96ec8f0082a765de8fe7d16560251871ba3304b46d4195838a7c5c"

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
