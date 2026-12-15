cask "portgec" do
  version "1.0.0"
  sha256 "d3bf4803aa76d23daa01a4fce4aae4dbb16132ebe3e5815166eb205d2b928ce3"

  url "https://github.com/skyeso/portgec-macos/releases/download/v#{version}/Portgec-v#{version}.zip"
  name "Portgeç"
  desc "IOKit & DiskArbitration tabanlı sıfır yüklü harici disk ve USB/Thunderbolt menü çubuğu aracı"
  homepage "https://github.com/skyeso/portgec-macos"

  depends_on macos: ">= :ventura"

  app "Portgeç.app"

  postflight do
    system_command "/usr/bin/xattr", args: ["-cr", "#{appdir}/Portgeç.app"]
  end

  uninstall quit: "com.skyeso.portgec"

  zap trash: [
    "~/Library/Preferences/com.skyeso.portgec.plist",
    "~/Library/Saved Application State/com.skyeso.portgec.savedState",
  ]
end
