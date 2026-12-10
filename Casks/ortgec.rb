cask "ortgec" do
  version "0.1"
  sha256 "1461c9aade8de7e5dda0890ea726e6ffd29d8f54c1db808b22ff3c97e53b467a"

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
