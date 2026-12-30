class Tokenuse < Formula
  desc "Local-only Rust TUI for AI coding tool token and cost usage"
  homepage "https://github.com/russmckendrick/tokenuse"
  version "1.6.1"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/russmckendrick/tokenuse/releases/download/v1.6.1/tokenuse-darwin-arm64"
      sha256 "4305928c2d90168d2930a5e0fc35af2742899c8940d522ff3eaec72a529a000b"
    else
      url "https://github.com/russmckendrick/tokenuse/releases/download/v1.6.1/tokenuse-darwin-amd64"
      sha256 "c0cf4adbfcd97ce6a8ec23f7f5ee3229971f6d9f4c25cb8344729b07809e41dc"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/russmckendrick/tokenuse/releases/download/v1.6.1/tokenuse-linux-arm64"
      sha256 "8b1a27dde17b546723dbcdcba750bb78f26c9bfe6f54b684b938a5dbab3b940f"
    else
      url "https://github.com/russmckendrick/tokenuse/releases/download/v1.6.1/tokenuse-linux-amd64"
      sha256 "b1bcd2a069624ed992a61072f336193aab9f0188c2029e46bcaf92705736699b"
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
