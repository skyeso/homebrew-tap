cask "carkgec" do
  version "1.0.1"
  sha256 "287cb735dc0de1c78679c9c82ab881044fd35e6a5ef12f97130da6a069fd53aa"

  url "https://github.com/skyeso/carkgec-macos/releases/download/v#{version}/Carkgec-v#{version}.zip"
  name "Çarkgeç"
  desc "Minimalist macOS dairesel hızlı kısayol çarkı"
  homepage "https://github.com/skyeso/carkgec-macos"

  app "Carkgec.app"

  postflight do
    system_command "/usr/bin/xattr", args: ["-cr", "#{appdir}/Carkgec.app"]
  end
end
