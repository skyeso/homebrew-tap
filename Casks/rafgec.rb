cask "rafgec" do
  version "1.1.1"
  sha256 "1b53cfbf16a530c7b286395eaf5d0b3b24cb754917ba7f7a0b12088dc76dff82"

  url "https://github.com/skyeso/rafgec-macos/releases/download/v#{version}/Rafgec-v#{version}.zip"
  name "Rafgeç"
  desc "Minimalist macOS menü çubuğu geçici dosya rafı"
  homepage "https://github.com/skyeso/rafgec-macos"

  app "Rafgec.app"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-cr", "{{appdir}}/Rafgec.app"]
  end
end
