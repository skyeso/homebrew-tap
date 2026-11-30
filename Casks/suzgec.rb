cask "suzgec" do
  version "1.0.0"
  sha256 "b415dd042d582492c6cca223fc80541ac061701b171ccb83a38969c1bb6cdf6f"

  url "https://github.com/skyeso/suzgec-macos/releases/download/v#{version}/Suzgec-v1.0.0.zip"
  name "Suzgec"
  desc "Saf Apple ImageIO ve PDFKit tabanlı hafif menü çubuğu görsel ve PDF sıkıştırıcı"
  homepage "https://github.com/skyeso/suzgec-macos"

  app "Suzgec.app"
end
