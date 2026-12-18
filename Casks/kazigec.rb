cask "kazigec" do
  version "0.3.6"
  sha256 "571ca4c4a46414ceab04194610ac979cf90866539893515cb417bb8b5c1da870"

  url "https://github.com/skyeso/kazigec-macos/releases/download/v#{version}/Kazigec-#{version}.zip"
  name "Kazıgeç"
  desc "Saf AppKit tabanlı macOS uygulama kökten kaldırıcı"
  homepage "https://github.com/skyeso/kazigec-macos"

  depends_on arch: :arm64
  depends_on macos: :monterey

  app "Kazıgeç.app"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-cr", "{{appdir}}/Kazıgeç.app"]
  end

  uninstall quit: "com.skyeso.kazigec"

  zap trash: [
    "~/Library/Preferences/com.skyeso.kazigec.plist",
    "~/Library/Saved Application State/com.skyeso.kazigec.savedState",
  ]
end
