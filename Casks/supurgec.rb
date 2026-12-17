cask "supurgec" do
  version "0.6.1-alpha"
  sha256 "79c2605b130db68ca4ee12c2aa611e2c4192e70ca8a2e83837bc84815207c8ee"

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
