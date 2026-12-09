cask "supurgec" do
  version "0.5.0-alpha"
  sha256 "170fc20f2964a2c64a4c9977820d0464c5fc06405d38397eca8a0c529cc77e4e"

  url "https://github.com/skyeso/supurgec-macos/releases/download/v#{version}/Supurgec-v0.5-alpha-macOS.dmg"
  name "Süpürgeç"
  desc "Yerel macOS temizlik, bakım, optimizasyon ve menü çubuğu sistem izleme uygulaması"
  homepage "https://github.com/skyeso/supurgec-macos"

  depends_on macos: :sonoma

  app "Süpürgeç.app"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-cr", "{{appdir}}/Süpürgeç.app"]
  end

  uninstall quit: "com.eso.supurgec"

  zap trash: [
    "~/Library/Preferences/com.eso.supurgec.plist",
    "~/Library/Saved Application State/com.eso.supurgec.savedState",
  ]
end
