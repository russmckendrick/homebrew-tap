class Tokenuse < Formula
  desc "Local-only Rust TUI for AI coding tool token and cost usage"
  homepage "https://github.com/russmckendrick/tokenuse"
  version "1.5.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/russmckendrick/tokenuse/releases/download/v1.5.0/tokenuse-darwin-arm64"
      sha256 "0118eae9535c395a520e74422c0bf962fc2a82dd706b14cfc3738dea3d7cd670"
    else
      url "https://github.com/russmckendrick/tokenuse/releases/download/v1.5.0/tokenuse-darwin-amd64"
      sha256 "80a42d7a380c18e993cefc84bbab6f530f823d5e2f2d97d38aa8e8fc8a8bb9d0"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/russmckendrick/tokenuse/releases/download/v1.5.0/tokenuse-linux-arm64"
      sha256 "3e4b52097d2252565f71c851a765b68df69f19e714342cbd4bdcfb1160595684"
    else
      url "https://github.com/russmckendrick/tokenuse/releases/download/v1.5.0/tokenuse-linux-amd64"
      sha256 "01c4febea885e43a7df72a894eab44b67b8b3cc76d1acc3e700394c83d6c6cba"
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
