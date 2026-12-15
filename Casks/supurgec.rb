cask "supurgec" do
  version "0.6.0-alpha"
  sha256 "8a9d4a42ff8ea2cb38b796a05b65abb7486f5914c15500bda9eb7a6aef87ea63"

  url "https://github.com/skyeso/supurgec-macos/releases/download/v#{version}/Supurgec-v0.6-alpha-macOS.dmg"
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
