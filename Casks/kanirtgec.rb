cask "kanirtgec" do
  version "0.1.0"
  sha256 "0fae682170292a2f76422eb3012a7484dc999e9cdeca90d30da59563994eedcf"

  url "https://github.com/skyeso/kanirtgec-macos/releases/download/v#{version}/Kanirtgec-v#{version}.zip"
  name "Kanırtgeç"
  desc "macOS uygulamalarını ve geride bıraktıkları dosyaları kaldırma aracı"
  homepage "https://github.com/skyeso/kanirtgec-macos"

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Kanirtgec.app"

  uninstall quit: "com.skyeso.kanirtgec"
end
