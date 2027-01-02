cask "rafgec" do
  version "1.3.0"
  sha256 "71752746e8fcaced7d3d4faf0e65b272473ff4b181bf8e1c543ead6a14b074b8"

  url "https://github.com/skyeso/rafgec-macos/releases/download/v#{version}/Rafgec-v#{version}.zip"
  name "Rafgeç"
  desc "Menü çubuğunda dosya, klasör ve görseller için kalıcı raf"
  homepage "https://github.com/skyeso/rafgec-macos"

  depends_on macos: ">= :ventura"
  depends_on arch: :arm64

  app "Rafgec.app"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-cr", "{{appdir}}/Rafgec.app"]
  end

  uninstall quit: "com.skyeso.rafgec"
end
