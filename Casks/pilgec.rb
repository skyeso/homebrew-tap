cask "pilgec" do
  version "1.1.3"
  sha256 "89dd88747fa594947cbd8b1b36a468124d8062bf0739a4ddcbe8f174da65f35e"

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
