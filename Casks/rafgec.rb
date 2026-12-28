cask "rafgec" do
  version "1.2.0"
  sha256 "413d264aa2cf4c7172a901dd8934e4151fa70803caf822bee0695f75e4c48743"

  url "https://github.com/skyeso/rafgec-macos/releases/download/v#{version}/Rafgec-v#{version}.zip"
  name "Rafgeç"
  desc "Minimalist macOS menü çubuğu geçici dosya rafı"
  homepage "https://github.com/skyeso/rafgec-macos"

  app "Rafgec.app"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-cr", "{{appdir}}/Rafgec.app"]
  end
end
