cask "russ-md" do
  version "0.0.2"
  sha256 "77be269a5feed79f3fe99d84ede12081c07b4fa1ecf2d3ed6f49c95ccc910809"

  url "https://github.com/russmckendrick/russ-md/releases/download/v#{version}/Russ.MD-#{version}-arm64.dmg"
  name "Russ.MD"
  desc "Markdown notes kept as plain files in a folder of your choosing"
  homepage "https://github.com/russmckendrick/russ-md"

  depends_on arch: :arm64
  depends_on macos: ">= :sequoia"

  livecheck do
    url :url
    strategy :github_latest
  end

  app "Russ.MD.app"

  # The app's own settings and cache. The notes folder is the user's and is
  # never touched.
  zap trash: [
    "~/Library/Application Support/Russ.MD",
    "~/Library/Caches/Russ.MD",
    "~/Library/Preferences/md.russ.RussMD.plist",
  ]
end
