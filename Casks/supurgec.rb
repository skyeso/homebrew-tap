cask "supurgec" do
  version "0.6.3-alpha"
  sha256 "8ac08492ebf667849f94f14c4ab0f9728eaf5c17769dce3da0a53318f5b18122"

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
