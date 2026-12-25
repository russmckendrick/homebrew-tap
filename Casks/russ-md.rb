cask "russ-md" do
  version "0.0.11"
  sha256 "6b260d73e4279a42167d6c9a725e4da2ace6e3ab59ed858a8555eb743eaae00e"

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
  # The app's own program is `russmd` inside the bundle, so the command is not.
  binary "#{appdir}/Russ.MD.app/Contents/MacOS/russmd-cli", target: "russmd"
  bash_completion "#{appdir}/Russ.MD.app/Contents/Resources/completions/russmd.bash"
  fish_completion "#{appdir}/Russ.MD.app/Contents/Resources/completions/russmd.fish"
  zsh_completion "#{appdir}/Russ.MD.app/Contents/Resources/completions/_russmd"

  # The app's own settings and cache. The notes folder is the user's and is
  # never touched.
  zap trash: [
    "~/Library/Application Support/Russ.MD",
    "~/Library/Caches/Russ.MD",
    "~/Library/Preferences/md.russ.RussMD.plist",
  ]
end
