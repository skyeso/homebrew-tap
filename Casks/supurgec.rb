cask "supurgec" do
  version "0.6.2-alpha"
  sha256 "4fc8d4c3c76447bf0d503b683fba509fe3234fcd14c820dec886f0f008fd376e"

  url "https://github.com/skyeso/supurgec-macos/releases/download/v#{version}/Supurgec-v#{version}-macOS.dmg"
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
