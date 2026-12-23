class SslToolkit < Formula
  desc "SSL certificate toolkit"
  homepage "https://github.com/russmckendrick/ssl-toolkit"
  version "1.0.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/russmckendrick/ssl-toolkit/releases/download/v1.0.0/ssl-toolkit-darwin-arm64"
      sha256 "76d97007dfaf209066b6ddd2c8c0c45404bcfd380fb7e8077c8fb3899b578028"
    else
      url "https://github.com/russmckendrick/ssl-toolkit/releases/download/v1.0.0/ssl-toolkit-darwin-amd64"
      sha256 "8e49a74aa1b4385b8a94b46c12222380965ac471571b66bab8b2a30e3f4a4432"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/russmckendrick/ssl-toolkit/releases/download/v1.0.0/ssl-toolkit-linux-arm64"
      sha256 "1aeb1266813bde25cfe25f1f1a60cf3d0c2b111d75386e68132193d74fce73e3"
    else
      url "https://github.com/russmckendrick/ssl-toolkit/releases/download/v1.0.0/ssl-toolkit-linux-amd64"
      sha256 "902fa06635ff3e927f3d19788c2f20e2bb9c79b487260b9bbcf4dd7e512b545f"
    end
  end

  def install
    os = OS.mac? ? "darwin" : "linux"
    arch = Hardware::CPU.arm? ? "arm64" : "amd64"

    bin.install "ssl-toolkit-#{os}-#{arch}" => "ssl-toolkit"
  end

  test do
    system "#{bin}/ssl-toolkit", "--version"
  end
end
