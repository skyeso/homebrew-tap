cask "supurgec" do
  version "0.6.4-alpha"
  sha256 "8407fa57dc1a9dc230bc2724ec920693e8a51bd0b55846b5c150f9e8d8dc5492"

  url "https://github.com/skyeso/supurgec-macos/releases/download/v#{version}/Supurgec-v#{version}-macOS.zip"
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
