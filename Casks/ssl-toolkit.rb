cask "ssl-toolkit" do
  version "1.1.0"
  sha256 "64f16d1d998506175011ced000a796f01b83ad4ba3245287ae901eda4ab69b7a"

  url "https://github.com/russmckendrick/ssl-toolkit/releases/download/v#{version}/ssl-toolkit-macos-universal.dmg"
  name "ssl-toolkit"
  desc "Check, watch and fix TLS"
  homepage "https://ssl-toolkit.dev/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :monterey"

  app "ssl-toolkit.app"
end
