cask "tiklagec" do
  version "0.1.0"
  sha256 "5968db881c879bc4206d1375550576473f0745216c09c42c338403fd620475ab"

  url "https://github.com/skyeso/tiklagec-macos/releases/download/v#{version}/Tiklagec-v#{version}.zip"
  name "Tıklageç"
  desc "Finder menüsünden dosya oluşturma, yol kopyalama ve Terminal açma aracı"
  homepage "https://github.com/skyeso/tiklagec-macos"

  depends_on arch: :arm64
  depends_on macos: ">= :ventura"

  app "Tiklagec.app"

  uninstall quit: "com.skyeso.tiklagec"
end
