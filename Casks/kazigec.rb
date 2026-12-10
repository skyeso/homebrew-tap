cask "kazigec" do
  version "0.1"
  sha256 "0d1218a1e4bfbf9a5362ab87b8f8718d770e90b8c951c0295b33ceab3b29e10a"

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
