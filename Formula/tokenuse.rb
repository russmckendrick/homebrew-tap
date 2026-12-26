class Tokenuse < Formula
  desc "Local-only Rust TUI for AI coding tool token and cost usage"
  homepage "https://github.com/russmckendrick/tokenuse"
  version "1.5.1"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/russmckendrick/tokenuse/releases/download/v1.5.1/tokenuse-darwin-arm64"
      sha256 "7d893ffcddfdf83336aec70b5dd1a7f76c46ebc080d4a10c85b8efea6ec9a1fa"
    else
      url "https://github.com/russmckendrick/tokenuse/releases/download/v1.5.1/tokenuse-darwin-amd64"
      sha256 "47211912a0f4e95108f7808cfd6d394ac9a915c9631dcfd7842e62e22a670423"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/russmckendrick/tokenuse/releases/download/v1.5.1/tokenuse-linux-arm64"
      sha256 "455d2e2b03a096d6e49d33bc5298d9972bddfe1fb5a6407be02477239d9c5a0e"
    else
      url "https://github.com/russmckendrick/tokenuse/releases/download/v1.5.1/tokenuse-linux-amd64"
      sha256 "dc8a1ea7dda1e2daaac496fbc4dc192003ccae669789b5dc18a28e11f4c5623b"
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
