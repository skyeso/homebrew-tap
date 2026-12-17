cask "ortgec" do
  version "0.1.2"
  sha256 "db2314a062456054c7ba09bde8dc5fde92128040f3d5e74f57510afa2a14c7db"

  url "https://github.com/skyeso/ortgec-macos/releases/download/v#{version}/Ortgec-#{version}.zip"
  name "Örtgeç"
  desc "Saf AppKit tabanlı, ultra düşük kaynak tüketimli macOS çentik ve ekran köşesi gizleyici"
  homepage "https://github.com/skyeso/ortgec-macos"

  depends_on macos: ">= :ventura"

  app "Örtgeç.app"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-cr", "#{appdir}/Örtgeç.app"]
  end

  uninstall quit: "com.skyeso.ortgec"

  zap trash: [
    "~/Library/Preferences/com.skyeso.ortgec.plist",
    "~/Library/Saved Application State/com.skyeso.ortgec.savedState",
  ]
end
