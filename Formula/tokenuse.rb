class Tokenuse < Formula
  desc "Local-only Rust TUI for AI coding tool token and cost usage"
  homepage "https://github.com/russmckendrick/tokenuse"
  version "1.7.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/russmckendrick/tokenuse/releases/download/v1.7.0/tokenuse-darwin-arm64"
      sha256 "3a8771b344aa88401ae1d40999eac3bea2a4e37784901e2c92c7b3fd9f3a2590"
    else
      url "https://github.com/russmckendrick/tokenuse/releases/download/v1.7.0/tokenuse-darwin-amd64"
      sha256 "69e6c10e07695090068808be164d03e604ec021330a2bf5a9c2299a319e525ab"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/russmckendrick/tokenuse/releases/download/v1.7.0/tokenuse-linux-arm64"
      sha256 "50ee6291771bab34753363ef97d86f7e82a8e33d417cd34caf869121dd9cb251"
    else
      url "https://github.com/russmckendrick/tokenuse/releases/download/v1.7.0/tokenuse-linux-amd64"
      sha256 "d50a804def036fcdfa71f568dc3a084251fd34b79a64e5f2f5396ac3052d4e73"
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
