class Tokenuse < Formula
  desc "Local-only Rust TUI for AI coding tool token and cost usage"
  homepage "https://github.com/russmckendrick/tokenuse"
  version "1.4.1"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/russmckendrick/tokenuse/releases/download/v1.4.1/tokenuse-darwin-arm64"
      sha256 "b13f2946dc97f4fd2f866becddfb6a06f952397c9f414656b5c81db5379bb954"
    else
      url "https://github.com/russmckendrick/tokenuse/releases/download/v1.4.1/tokenuse-darwin-amd64"
      sha256 "28bd766aeebb21de811bac56aa9ea17fe49c4b5bbe4c352466f2d4a7e9e14ee3"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/russmckendrick/tokenuse/releases/download/v1.4.1/tokenuse-linux-arm64"
      sha256 "6d86be2a284ef1bd4dc6765376c50788b6b53ee4661177ca6c57fafae17fb44b"
    else
      url "https://github.com/russmckendrick/tokenuse/releases/download/v1.4.1/tokenuse-linux-amd64"
      sha256 "7926049b22798a44aa6d1ae838320a52e4a16a6de0c62d55993aa9730816c46f"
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
