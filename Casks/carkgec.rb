cask "carkgec" do
  version "1.0.0"
  sha256 "20cb6718e2330ec0ed4db03b6a4a3e169508e8c41555d7823f034e3ee524cdd1"

  url "https://github.com/skyeso/carkgec-macos/releases/download/v#{version}/Carkgec-v#{version}.zip"
  name "Çarkgeç"
  desc "Minimalist macOS dairesel hızlı kısayol çarkı"
  homepage "https://github.com/skyeso/carkgec-macos"

  app "Carkgec.app"

  postflight do
    system_command "/usr/bin/xattr", args: ["-cr", "#{appdir}/Carkgec.app"]
  end
end
