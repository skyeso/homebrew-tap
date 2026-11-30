cask "secgec" do
  version "1.0.0"
  sha256 "5e4dcd16e9c7d01163ee2b90cf1be39ee757bae8559a156821e010676ec7df13"

  url "https://github.com/skyeso/secgec-macos/releases/download/v#{version}/secgec-v#{version}.zip"
  name "Seçgeç"
  desc "Saf AppKit tabanlı, ultra düşük kaynak tüketimli macOS metin seçim araç çubuğu"
  homepage "https://github.com/skyeso/secgec-macos"

  depends_on macos: :ventura
  depends_on arch: :arm64

  app "Seçgeç.app"
end
