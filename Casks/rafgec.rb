cask "rafgec" do
  version "1.1.0"
  sha256 "b5f96cc44a872b0a6e2183a1c5228ef2b35dcf8aa8d53334988f2fac78a73bfc"

  url "https://github.com/skyeso/rafgec-macos/releases/download/v#{version}/Rafgec-v#{version}.zip"
  name "Rafgeç"
  desc "Minimalist macOS menü çubuğu geçici dosya rafı"
  homepage "https://github.com/skyeso/rafgec-macos"

  app "Rafgec.app"

  postflight do
    system_command "/usr/bin/xattr", args: ["-cr", "#{appdir}/Rafgec.app"]
  end
end
