cask "kazigec" do
  version "0.3"
  sha256 "c1ee0d515287ac0debcfd8f42d42d5ae37768eae445e34391fa496385c01be5a"

  url "https://github.com/skyeso/kazigec-macos/releases/download/v#{version}/Kazigec-#{version}.zip"
  name "Kazıgeç"
  desc "Saf AppKit tabanlı macOS uygulama kökten kaldırıcı"
  homepage "https://github.com/skyeso/kazigec-macos"

  depends_on arch: :arm64
  depends_on macos: :monterey

  app "Kazıgeç.app"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-cr", "{{appdir}}/Kazıgeç.app"]
  end

  uninstall quit: "com.skyeso.kazigec"

  zap trash: [
    "~/Library/Preferences/com.skyeso.kazigec.plist",
    "~/Library/Saved Application State/com.skyeso.kazigec.savedState",
  ]
end
