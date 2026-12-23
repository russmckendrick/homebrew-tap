class SslToolkitCli < Formula
  desc "Check, watch and fix TLS from your terminal"
  homepage "https://github.com/russmckendrick/ssl-toolkit"
  version "1.1.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/russmckendrick/ssl-toolkit/releases/download/v1.1.0/ssl-toolkit-cli-darwin-arm64"
      sha256 "a4da85d66aa82c389db5e59cce5166a0f98574d064a2e954cbb701e169044d0d"
    else
      url "https://github.com/russmckendrick/ssl-toolkit/releases/download/v1.1.0/ssl-toolkit-cli-darwin-amd64"
      sha256 "91ea9c84cc5710abcb39d0a2106a3dc0ee52764bee5d0a9de06a005c3d392711"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/russmckendrick/ssl-toolkit/releases/download/v1.1.0/ssl-toolkit-cli-linux-arm64"
      sha256 "e9db8ea964744da6259247d877d797c23eeded38397977078a8b5247d74f7fb5"
    else
      url "https://github.com/russmckendrick/ssl-toolkit/releases/download/v1.1.0/ssl-toolkit-cli-linux-amd64"
      sha256 "5999246622b70db8a1501c31f37565110ab9404f7c4e5c309381205ca904a39b"
    end
  end

  def install
    os = OS.mac? ? "darwin" : "linux"
    arch = Hardware::CPU.arm? ? "arm64" : "amd64"

    bin.install "ssl-toolkit-cli-#{os}-#{arch}" => "ssl-toolkit-cli"
  end

  def caveats
    "Up to 1.0.0 this command was called ssl-toolkit. That is now the desktop app."
  end

  test do
    system "#{bin}/ssl-toolkit-cli", "--version"
  end
end
