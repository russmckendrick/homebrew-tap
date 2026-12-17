class Tokenuse < Formula
  desc "Local-only Rust TUI for AI coding tool token and cost usage"
  homepage "https://github.com/russmckendrick/tokenuse"
  version "1.4.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/russmckendrick/tokenuse/releases/download/v1.4.0/tokenuse-darwin-arm64"
      sha256 "20a006307b2fde28c32341094afb3fc7a6cb96b996104a0b82f305496f5870be"
    else
      url "https://github.com/russmckendrick/tokenuse/releases/download/v1.4.0/tokenuse-darwin-amd64"
      sha256 "eedd11dfffe853f4d59de3dc13dffda3f4c4e7a85de5eac8ab13cd48320ade36"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/russmckendrick/tokenuse/releases/download/v1.4.0/tokenuse-linux-arm64"
      sha256 "bf7dd948c10095f9c92f60ac4ab1af8a3182380dadae2f060bf62fd035111e88"
    else
      url "https://github.com/russmckendrick/tokenuse/releases/download/v1.4.0/tokenuse-linux-amd64"
      sha256 "92289ca2d534bcae6a81e1cb6f4131e8894ada57d16fcfa4b022229c0c04a46b"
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
