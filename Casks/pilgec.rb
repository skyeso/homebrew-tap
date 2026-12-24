cask "pilgec" do
  version "1.1.0"
  sha256 "7a38f697e20adfc28ca0d7dff9747acca90f806e818e4df715b5958bd16565bf"

  url "https://github.com/skyeso/pilgec-macos/releases/download/v#{version}/pilgec-v#{version}.zip"
  name "Pilgeç"
  desc "Pil sağlığını ve anlık güç tüketimini menü çubuğunda gösteren ultra hafif izleyici"
  homepage "https://github.com/skyeso/pilgec-macos"

  depends_on macos: :ventura
  depends_on arch: :arm64

  app "Pilgeç.app"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-cr", "{{appdir}}/Pilgeç.app"]
  end

  uninstall quit: "com.eso.pilgec"

  zap trash: [
    "~/Library/Preferences/com.eso.pilgec.plist",
    "~/Library/Saved Application State/com.eso.pilgec.savedState",
  ]
end
