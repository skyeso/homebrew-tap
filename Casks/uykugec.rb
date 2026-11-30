cask "uykugec" do
  version "1.0.0"
  sha256 "8e52e2c71e489609b8e4ea5ef75d535262db9c47784930f0d7ba4bc94417dd65"

  url "https://github.com/skyeso/uykugec-macos/releases/download/v#{version}/Uykugec-1.0.0.zip"
  name "Uykugeç"
  desc "Saf Swift, AppKit ve IOKit tabanlı ultra hafif menü çubuğu uyku engelleyici"
  homepage "https://github.com/skyeso/uykugec-macos"

  depends_on macos: ">= :ventura"

  app "Uykugeç.app"
end
