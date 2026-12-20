cask "russ-md" do
  version "0.0.4"
  sha256 "cc52af8923358fb146f9b30c02a2a9aa8287ae38c506ed55c5ca3dec459e34f2"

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
