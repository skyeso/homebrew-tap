cask "kaygec" do
  version "1.0.1"
  sha256 "dcb7ae7cef876e89fe6a23aca9aae82d1c20291032456804d68d319fd52e8811"

  url "https://github.com/skyeso/kaygec-macos/releases/download/v#{version}/Kaygec-v#{version}.zip"
  name "Kaygeç"
  desc "Minimalist macOS harici fare akıcı kaydırma ve yön ters çevirme aracı"
  homepage "https://github.com/skyeso/kaygec-macos"

  app "Kaygec.app"

  postflight do
    system_command "/usr/bin/xattr", args: ["-cr", "#{appdir}/Kaygec.app"]
  end
end
