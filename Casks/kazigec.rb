cask "kazigec" do
  version "0.2"
  sha256 "6681dd0b499f583a87d113510f993852fee042c01358dd96a1e758052494aef2"

  url "https://github.com/skyeso/kazigec-macos/releases/download/v#{version}/Kazigec-#{version}.zip"
  name "Kazıgeç"
  desc "Saf AppKit tabanlı macOS uygulama kökten kaldırıcı"
  homepage "https://github.com/skyeso/kazigec-macos"

  depends_on macos: ">= :monterey"

  app "Kazıgeç.app"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-cr", "#{appdir}/Kazıgeç.app"]
  end

  uninstall quit: "com.skyeso.kazigec"

  zap trash: [
    "~/Library/Preferences/com.skyeso.kazigec.plist",
    "~/Library/Saved Application State/com.skyeso.kazigec.savedState",
  ]
end
