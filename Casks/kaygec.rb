cask "kaygec" do
  version "1.0.0"
  sha256 "dccc676c756175b47cdc916dde30a71c1154fa395f64ba01ebd90c027c8cf047"

  url "https://github.com/skyeso/kaygec-macos/releases/download/v#{version}/Kaygec-v#{version}.zip"
  name "Kaygeç"
  desc "Minimalist macOS harici fare akıcı kaydırma ve yön ters çevirme aracı"
  homepage "https://github.com/skyeso/kaygec-macos"

  app "Kaygec.app"

  postflight do
    system_command "/usr/bin/xattr", args: ["-cr", "#{appdir}/Kaygec.app"]
  end
end
