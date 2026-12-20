cask "russ-md" do
  version "0.0.1"
  sha256 "9b413abc766d74bdf3a5f24946246df132649fbfdbc69df8257b816d635459c9"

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
