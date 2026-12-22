cask "russ-md" do
  version "0.0.6"
  sha256 "3686771ca676b404ac0e1e98820f60a0fbf3b2949a1513384c79582ef03bcaa5"

  url "https://github.com/russmckendrick/russ-md/releases/download/v#{version}/Russ.MD-#{version}-arm64.dmg"
  name "Russ.MD"
  desc "Markdown notes kept as plain files in a folder of your choosing"
  homepage "https://github.com/russmckendrick/russ-md"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Russ.MD.app"

  # The app's own settings and cache. The notes folder is the user's and is
  # never touched.
  zap trash: [
    "~/Library/Application Support/Russ.MD",
    "~/Library/Caches/Russ.MD",
    "~/Library/Preferences/md.russ.RussMD.plist",
  ]
end
