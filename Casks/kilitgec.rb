cask "kilitgec" do
  version "0.1"
  sha256 "bdefa148dc9ef5ae659eabd117dd6123e14fd8a2d746fe75bd02a3b7746c3d2d"

  url "https://github.com/skyeso/kilitgec-macos/releases/download/v#{version}/Kilitgec-#{version}.zip"
  name "Kilitgeç"
  desc "macOS menü çubuğu uygulaması"
  homepage "https://github.com/skyeso/kilitgec-macos"

  app "Kilitgeç.app"
end
