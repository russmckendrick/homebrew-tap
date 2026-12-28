class Tokenuse < Formula
  desc "Local-only Rust TUI for AI coding tool token and cost usage"
  homepage "https://github.com/russmckendrick/tokenuse"
  version "1.6.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/russmckendrick/tokenuse/releases/download/v1.6.0/tokenuse-darwin-arm64"
      sha256 "0203db11a8102a8bb9a164efef47642377773f32fec586b4232b4b701d440fc5"
    else
      url "https://github.com/russmckendrick/tokenuse/releases/download/v1.6.0/tokenuse-darwin-amd64"
      sha256 "2d8afcc5b3fbecaa071c33b99f0053c877e83b2967b969ea15b7db8631d86d73"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/russmckendrick/tokenuse/releases/download/v1.6.0/tokenuse-linux-arm64"
      sha256 "9b3e710b721ba8a688809a68f772e1254f4472a267ddaa27a92bc2070377be15"
    else
      url "https://github.com/russmckendrick/tokenuse/releases/download/v1.6.0/tokenuse-linux-amd64"
      sha256 "a6753d4d921202a22b0f4e6071f9e732df5ef08c368be4e6098c173043957636"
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
