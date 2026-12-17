cask "tokenuse-desktop" do
  version "1.4.2"
  sha256 "1a5540c2f8b26ff9376bc4ff47909073faf79e96a74110d7bda6bff8289bf82b"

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
