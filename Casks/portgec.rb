cask "portgec" do
  version "0.2"
  sha256 "236c996c836ca1c468ae884512130ab749de4a77a94a08e6cfd0e8c68662b21e"

  url "https://github.com/skyeso/portgec-macos/releases/download/v#{version}/Portgec-#{version}.zip"
  name "Portgeç"
  desc "Saf AppKit tabanlı macOS port ve ağ bağlantısı yöneticisi"
  homepage "https://github.com/skyeso/portgec-macos"

  depends_on macos: ">= :monterey"

  app "Portgeç.app"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-cr", "#{appdir}/Portgeç.app"]
  end

  uninstall quit: "com.skyeso.portgec"

  zap trash: [
    "~/Library/Preferences/com.skyeso.portgec.plist",
    "~/Library/Saved Application State/com.skyeso.portgec.savedState",
  ]
end
