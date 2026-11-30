cask "holymoly" do
  version "1.0.0"
  sha256 "0e3a26a75c32fbadab85d4df393041aebba30885f6e814d43effaaed5177eb49"

  url "https://github.com/skyeso/holymoly/releases/download/v#{version}/Holymoly-v1.0.0.zip"
  name "Holymoly"
  desc "Hafif macOS DNS ve ping menü çubuğu aracı"
  homepage "https://github.com/skyeso/holymoly"

  app "Holymoly.app"
end
