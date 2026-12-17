cask "kazigec" do
  version "0.3.4"
  sha256 "e9cc7b1cf927e3650c33c14299640d7347d1ed38641c252cbfce62eafa152056"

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
