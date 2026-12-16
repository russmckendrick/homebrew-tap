class Tokenuse < Formula
  desc "Local-only Rust TUI for AI coding tool token and cost usage"
  homepage "https://github.com/russmckendrick/tokenuse"
  version "1.3.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/russmckendrick/tokenuse/releases/download/v1.3.0/tokenuse-darwin-arm64"
      sha256 "7d698bac7f090f97c9aca09bcace35c6af31003b941d716d0ff4c0c8ee138290"
    else
      url "https://github.com/russmckendrick/tokenuse/releases/download/v1.3.0/tokenuse-darwin-amd64"
      sha256 "92eb1167ad882045b3d0ae6be29085f56441e7a1582d803e0593f99aeb337a8f"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/russmckendrick/tokenuse/releases/download/v1.3.0/tokenuse-linux-arm64"
      sha256 "aae7ec3c481db1bf3fc171a40a7c26ea85eedcb1d81c18ff4eaf6b36306f62ba"
    else
      url "https://github.com/russmckendrick/tokenuse/releases/download/v1.3.0/tokenuse-linux-amd64"
      sha256 "691cd216c539977204aca806c617f2b669072f91e7aeaca98f9e12b8f7080181"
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
