cask "terminal-svg" do
  version "1.0.0"

  on_macos do
    on_arm do
      sha256 "0ec9be8d313916d63e867975df1c0267c6dc482a3ac9c6dbe51752b128bd6388"

      url "https://github.com/russmckendrick/terminal-svg/releases/download/v#{version}/Terminal-SVG-#{version}-arm64.dmg"

      depends_on macos: :sequoia

      app "Terminal SVG.app"
      binary "#{appdir}/Terminal SVG.app/Contents/MacOS/terminal-svg"
      manpage "#{appdir}/Terminal SVG.app/Contents/Resources/terminal-svg.1"
      bash_completion "#{appdir}/Terminal SVG.app/Contents/Resources/completions/terminal-svg.bash"
      fish_completion "#{appdir}/Terminal SVG.app/Contents/Resources/completions/terminal-svg.fish"
      zsh_completion "#{appdir}/Terminal SVG.app/Contents/Resources/completions/_terminal-svg"
    end
    on_intel do
      sha256 "28a2299f4ac5e918167ddbab0d0f3ce8a69ae733a4bedc211d9f59e4e187c5a8"

      url "https://github.com/russmckendrick/terminal-svg/releases/download/v#{version}/terminal-svg-darwin-amd64"

      binary "terminal-svg-darwin-amd64", target: "terminal-svg"
    end
  end

  on_linux do
    on_arm do
      sha256 "e8cb8a539b92fd43d4e5da39f564698298ef1e673784ee043f690e1a313b0679"

      url "https://github.com/russmckendrick/terminal-svg/releases/download/v#{version}/terminal-svg-linux-arm64"

      binary "terminal-svg-linux-arm64", target: "terminal-svg"
    end
    on_intel do
      sha256 "18dd3764fcd1332a0a03189113faba90254076fa51339252685dde6b4c15f159"

      url "https://github.com/russmckendrick/terminal-svg/releases/download/v#{version}/terminal-svg-linux-amd64"

      binary "terminal-svg-linux-amd64", target: "terminal-svg"
    end
  end

  name "Terminal SVG"
  desc "Record a terminal and turn it into an animated SVG"
  homepage "https://terminal-svg.dev/"

  livecheck do
    url :url
    strategy :github_latest
  end

  # The app's own settings. Recordings are the user's and are never touched.
  zap trash: "~/Library/Application Support/Terminal SVG"
end
