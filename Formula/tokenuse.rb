class Tokenuse < Formula
  desc "Local-only Rust TUI for AI coding tool token and cost usage"
  homepage "https://github.com/russmckendrick/tokenuse"
  version "1.4.2"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/russmckendrick/tokenuse/releases/download/v1.4.2/tokenuse-darwin-arm64"
      sha256 "60ff4281ae059dde5b840667d263c2a1ba8689bcbe1202f79e9ca18adda2fc34"
    else
      url "https://github.com/russmckendrick/tokenuse/releases/download/v1.4.2/tokenuse-darwin-amd64"
      sha256 "c1b5f0709c2f4f96316881c1a678968479d94a843d4d841cbb16551ee005b94b"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/russmckendrick/tokenuse/releases/download/v1.4.2/tokenuse-linux-arm64"
      sha256 "a91091958746310179f396f67aad6e1b0d9b06ca8ad0f7e71642a4400ce41608"
    else
      url "https://github.com/russmckendrick/tokenuse/releases/download/v1.4.2/tokenuse-linux-amd64"
      sha256 "9c1fb4fa5f65398a38de8fb17583df572cfa86c2ebeb4ae6cdefbff0d4e9f2af"
    end
  end

  def install
    on_macos do
      if Hardware::CPU.arm?
        bin.install "tokenuse-darwin-arm64" => "tokenuse"
      else
        bin.install "tokenuse-darwin-amd64" => "tokenuse"
      end
    end

    on_linux do
      if Hardware::CPU.arm?
        bin.install "tokenuse-linux-arm64" => "tokenuse"
      else
        bin.install "tokenuse-linux-amd64" => "tokenuse"
      end
    end
  end

  test do
    assert_match "tokenuse", shell_output("#{bin}/tokenuse --version")
  end
end
