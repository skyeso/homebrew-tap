cask "pilgec" do
  version "1.0.2"
  sha256 "7c9a3a9f401070ce6446bd7892bf3849ad3e3bf7c1cf60855cd24c99c4c94eef"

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
