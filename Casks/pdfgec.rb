cask "pdfgec" do
  version "1.0.0"
  sha256 "04d1efeef7835d8f5a3faa625b17e22c5f4748c76d6d42117d7fb3eecdc77ab2"

  url "https://github.com/skyeso/pdfgec-macos/releases/download/v#{version}/PDFgec-v#{version}.zip"
  name "PDFgeç"
  desc "Minimalist macOS PDF birleştirici ve görselden PDF oluşturucu"
  homepage "https://github.com/skyeso/pdfgec-macos"

  app "PDFgec.app"

  postflight do
    system_command "/usr/bin/xattr", args: ["-cr", "#{appdir}/PDFgec.app"]
  end
end
