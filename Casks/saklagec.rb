cask "saklagec" do
  version "1.0.0"
  sha256 "127418ddbbdae24e64e8eb6879957442bc8156b0e25e1391022e303adb66b85d"

  url "https://github.com/skyeso/saklagec-macos/releases/download/v#{version}/Saklagec-macOS.zip"
  name "Saklageç"
  desc "Saf AppKit tabanlı, sıfır arka plan yüklü minimalist macOS menü çubuğu ikon gizleyici"
  homepage "https://github.com/skyeso/saklagec-macos"

  depends_on macos: :ventura

  app "Saklageç.app"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-cr", "{{appdir}}/Saklageç.app"]
  end

  uninstall quit: "com.local.saklagec"

  zap trash: [
    "~/Library/Preferences/com.local.saklagec.plist",
    "~/Library/Saved Application State/com.local.saklagec.savedState",
  ]
end
