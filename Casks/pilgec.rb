cask "pilgec" do
  version "1.2.0"
  sha256 "00747f9345595e6502c54f0ce2f413514b0847ca4478b3bb9f144ea248c3bfc4"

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
