class Aicommit < Formula
  desc "AI-assisted Git commit messages"
  homepage "https://github.com/russmckendrick/aicommit"
  version "1.0.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/russmckendrick/aicommit/releases/download/v1.0.0/aic-darwin-arm64"
      sha256 "aa6cf156cedaedf4267f6efc78aec5ba5c90032972f831b28c62d95d271158bb"
    else
      url "https://github.com/russmckendrick/aicommit/releases/download/v1.0.0/aic-darwin-amd64"
      sha256 "8a2df8a5dad793d41747c234b1571d1f16a209f51bc2bfcdf28d4531c9737780"
    end
  end

  def install
    if Hardware::CPU.arm?
      bin.install "aic-darwin-arm64" => "aic"
    else
      bin.install "aic-darwin-amd64" => "aic"
    end
  end

  test do
    system "#{bin}/aic", "--version"
  end
end
