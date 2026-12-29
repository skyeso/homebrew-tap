cask "simgec" do
  version "1.2"
  sha256 "6f286cbc8d50e59205200d059cf8d8b35f03a77f6e0cf7915a9bebe2d2a440b4"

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
    “Oturum açınca yeniden uygula” seçeneği varsayılan olarak kapalıdır.
    Simgeyi gizlediğinizde yeni uygulamaların denetim uyarısı da görünmez.
    Önceki tercihe dönmek için kaldırmadan önce Simgeç’te “Geri al”ı seçin.
  EOS
end
