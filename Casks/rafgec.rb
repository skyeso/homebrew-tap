cask "rafgec" do
  version "1.0.1"
  sha256 "28a2498b9b7b108fab17f35ccebec4962671b19bca7981337910dc430ff3b253"

  url "https://github.com/skyeso/rafgec-macos/releases/download/v#{version}/Rafgec-v#{version}.zip"
  name "Rafgeç"
  desc "Minimalist macOS menü çubuğu geçici dosya rafı"
  homepage "https://github.com/skyeso/rafgec-macos"

  app "Rafgec.app"

  postflight do
    system_command "/usr/bin/xattr", args: ["-cr", "#{appdir}/Rafgec.app"]
  end
end
