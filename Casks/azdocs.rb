cask "azdocs" do
  version "1.0.0"

  on_macos do
    on_arm do
      sha256 "9a6510df469444364b99628ad38263dbae769a5a0cfa35822d4d28d8d2202334"

      url "https://github.com/russmckendrick/azdocs/releases/download/v#{version}/azdocs-desktop-macos-arm64.dmg"

      depends_on macos: :ventura

      app "azdocs.app"
      binary "#{appdir}/azdocs.app/Contents/MacOS/azdocs"
      manpage "#{appdir}/azdocs.app/Contents/Resources/azdocs.1"
      bash_completion "#{appdir}/azdocs.app/Contents/Resources/completions/azdocs.bash"
      fish_completion "#{appdir}/azdocs.app/Contents/Resources/completions/azdocs.fish"
      zsh_completion "#{appdir}/azdocs.app/Contents/Resources/completions/_azdocs"
    end
    on_intel do
      sha256 "7afdf0e83cb3cf240f3fe3be292a477df6067aad581e9a8841fb2b7608640aa2"

      url "https://github.com/russmckendrick/azdocs/releases/download/v#{version}/azdocs-darwin-amd64.tar.gz"

      binary "azdocs"
    end
  end

  on_linux do
    on_arm do
      sha256 "1c48b5c130c025193592c4fbe7af628bb1df3750dd2ac40367f5fd2e6a204a19"

      url "https://github.com/russmckendrick/azdocs/releases/download/v#{version}/azdocs-linux-arm64.tar.gz"

      binary "azdocs"
    end
    on_intel do
      sha256 "d747906e6bc2d9c938416c4860d066478a46e65e231e08f40490eb196ad9c2bb"

      url "https://github.com/russmckendrick/azdocs/releases/download/v#{version}/azdocs-linux-amd64.tar.gz"

      binary "azdocs"
    end
  end

  name "azdocs"
  desc "Audit, explore and document Azure estates from local snapshots"
  homepage "https://github.com/russmckendrick/azdocs"

  livecheck do
    url :url
    strategy :github_latest
  end
end
