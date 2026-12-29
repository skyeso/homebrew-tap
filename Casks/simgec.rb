cask "simgec" do
  version "1.0"
  sha256 "ebf6d222cde3142812fe5316b53702fb03803efcb42d19edbdab50e72a2be7e4"

  url "https://github.com/skyeso/simgec-macos/releases/download/v#{version}/Simgec-v#{version}.zip"
  name "Simgeç"
  desc "Menü çubuğundaki sistem denetimi simgesinin görünürlüğünü yönetir"
  homepage "https://github.com/skyeso/simgec-macos"

  depends_on arch: :arm64
  depends_on macos: :golden_gate

  app "Simgeç.app"

  uninstall quit: "local.simgec.MenuPreference"

  caveats <<~EOS
    Simgeç için macOS 27.3 veya üzeri gerekir. Bu sürüm ad hoc imzalıdır.
    Simgeyi gizlediğinizde yeni uygulamaların denetim uyarısı da görünmez.
    Önceki tercihe dönmek için kaldırmadan önce Simgeç’te “Geri al”ı seçin.
  EOS
end
