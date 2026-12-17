cask "ortgec" do
  version "0.1.1"
  sha256 "c2a110fe024ebd35c5cf88d227afe5443f4e2696f6d65f5a28503c34a0481fed"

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
