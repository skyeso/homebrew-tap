cask "pilgec" do
  version "1.0.0"
  sha256 "18bf3085e402e3566f923369025d862667f99900326bbf7f133cdc9f3e5e3df0"

  url "https://github.com/skyeso/pilgec-macos/releases/download/v#{version}/Pilgeç-v1.0.0.zip"
  name "Pilgeç"
  desc "Hafif macOS menü çubuğu pil ve güç izleme aracı"
  homepage "https://github.com/skyeso/pilgec-macos"

  app "Pilgeç.app"
end
