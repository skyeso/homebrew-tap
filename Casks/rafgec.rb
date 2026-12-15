cask "rafgec" do
  version "1.0.0"
  sha256 "9c1377565761f0036c08eaab3eddca4b7defb507b708d768e20fcf8ef55db6b5"

  url "https://github.com/skyeso/rafgec-macos/releases/download/v#{version}/Rafgec-v#{version}.zip"
  name "Rafgeç"
  desc "Minimalist macOS menü çubuğu geçici dosya rafı"
  homepage "https://github.com/skyeso/rafgec-macos"

  app "Rafgec.app"

  postflight do
    system_command "/usr/bin/xattr", args: ["-cr", "#{appdir}/Rafgec.app"]
  end
end
