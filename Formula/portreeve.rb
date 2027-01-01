class Portreeve < Formula
  desc "Find and stop the dev servers that coding agents leave running"
  homepage "https://github.com/russmckendrick/portreeve"
  version "0.1.0"

  depends_on :macos

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/russmckendrick/portreeve/releases/download/v0.1.0/portreeve-darwin-arm64"
      sha256 "52c55aae3958316a5025e706fa71f88419cb02ae58263620843f6ea30156cb3a"
    else
      url "https://github.com/russmckendrick/portreeve/releases/download/v0.1.0/portreeve-darwin-amd64"
      sha256 "a3a433f8c0aa0c335afc53bf2d0a2b5725d05286a876aa5458ae4a6dc0e4788e"
    end
  end

  def install
    bin.install Dir["portreeve-darwin-*"].first => "portreeve"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/portreeve --version")
  end
end
