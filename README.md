# skyeso/homebrew-tap

**Ataç**, **Süpürgeç**, **Süzgeç**, **Holymoly**, **Pilgeç**, **Uykugeç**, **Seçgeç**, **Örtgeç**, **Kilitgeç**, **Kazıgeç**, **Portgeç**, **Tıklageç**, **Simgeç** ve **Rafgeç** macOS uygulamaları için resmi Homebrew Tap deposu.

> **Not:** Yeni Homebrew sürümlerinde resmi olmayan tap'ler varsayılan olarak güvenilmez sayılır. Kurulumda `Refusing to load cask ... from untrusted tap` hatası alırsanız bir kez `brew trust skyeso/tap` çalıştırıp kurulumu tekrarlayın.

## Uygulamalar ve Kurulum

### 1. Ataç — Ultra Hafif Pano (Clipboard) Yöneticisi

```bash
brew tap skyeso/tap && brew install --cask skyeso/tap/atac
```

- Güncelleme: `brew upgrade --cask atac`
- Kaldırma: `brew uninstall --cask atac`
- Kaynak kod ve sürüm notları: [skyeso/atac-macos](https://github.com/skyeso/atac-macos)

---

### 2. Süpürgeç — macOS Bakım, Temizlik ve Sistem Stüdyosu

```bash
brew tap skyeso/tap && brew install --cask skyeso/tap/supurgec
```

- Güncelleme: `brew upgrade --cask supurgec`
- Kaldırma: `brew uninstall --cask supurgec`
- Kaynak kod ve sürüm notları: [skyeso/supurgec-macos](https://github.com/skyeso/supurgec-macos)

---

### 3. Süzgeç — Görsel ve PDF Sıkıştırıcı

```bash
brew tap skyeso/tap && brew install --cask skyeso/tap/suzgec
```

- Güncelleme: `brew upgrade --cask suzgec`
- Kaldırma: `brew uninstall --cask suzgec`
- Kaynak kod ve sürüm notları: [skyeso/suzgec-macos](https://github.com/skyeso/suzgec-macos)

---

### 4. Holymoly — DNS ve Ping Menü Çubuğu Aracı

```bash
brew tap skyeso/tap && brew install --cask skyeso/tap/holymoly
```

- Güncelleme: `brew upgrade --cask holymoly`
- Kaldırma: `brew uninstall --cask holymoly`
- Kaynak kod ve sürüm notları: [skyeso/holymoly](https://github.com/skyeso/holymoly)

---

### 5. Pilgeç — Pil ve Güç Tüketimi İzleyicisi

```bash
brew tap skyeso/tap && brew install --cask skyeso/tap/pilgec
```

- Güncelleme: `brew upgrade --cask pilgec`
- Kaldırma: `brew uninstall --cask pilgec`
- Kaynak kod ve sürüm notları: [skyeso/pilgec-macos](https://github.com/skyeso/pilgec-macos)

---

### 6. Uykugeç — Menü Çubuğu Uyku Engelleyici

```bash
brew tap skyeso/tap && brew install --cask skyeso/tap/uykugec
```

- Güncelleme: `brew upgrade --cask uykugec`
- Kaldırma: `brew uninstall --cask uykugec`
- Kaynak kod ve sürüm notları: [skyeso/uykugec-macos](https://github.com/skyeso/uykugec-macos)

---

### 7. Seçgeç — Metin Seçim Araç Çubuğu

```bash
brew tap skyeso/tap && brew install --cask skyeso/tap/secgec
```

- Güncelleme: `brew upgrade --cask secgec`
- Kaldırma: `brew uninstall --cask secgec`
- Kaynak kod ve sürüm notları: [skyeso/secgec-macos](https://github.com/skyeso/secgec-macos)

---

### 8. Örtgeç — Çentik (Notch) ve Ekran Köşesi Gizleyici

```bash
brew tap skyeso/tap && brew install --cask skyeso/tap/ortgec
```

- Güncelleme: `brew upgrade --cask ortgec`
- Kaldırma: `brew uninstall --cask ortgec`
- Kaynak kod ve sürüm notları: [skyeso/ortgec-macos](https://github.com/skyeso/ortgec-macos)

---

### 9. Kilitgeç — Menü Çubuğu Klavye Kilitleyici

```bash
brew tap skyeso/tap && brew install --cask skyeso/tap/kilitgec
```

- Güncelleme: `brew upgrade --cask kilitgec`
- Kaldırma: `brew uninstall --cask kilitgec`
- Kaynak kod ve sürüm notları: [skyeso/kilitgec-macos](https://github.com/skyeso/kilitgec-macos)

---

### 10. Kazıgeç — Uygulama Kökten Kaldırıcı

```bash
brew tap skyeso/tap && brew install --cask skyeso/tap/kazigec
```

- Güncelleme: `brew upgrade --cask kazigec`
- Kaldırma: `brew uninstall --cask kazigec`
- Kaynak kod ve sürüm notları: [skyeso/kazigec-macos](https://github.com/skyeso/kazigec-macos)

---

### 11. Portgeç — Port ve Ağ Bağlantısı Yöneticisi

```bash
brew tap skyeso/tap && brew install --cask skyeso/tap/portgec
```

- Güncelleme: `brew upgrade --cask portgec`
- Kaldırma: `brew uninstall --cask portgec`
- Kaynak kod ve sürüm notları: [skyeso/portgec-macos](https://github.com/skyeso/portgec-macos)

> Ataç, Süpürgeç, Pilgeç, Seçgeç, Örtgeç, Kazıgeç ve Portgeç kurulumlarında Gatekeeper karantina bayrağı otomatik temizlenir ve uygulamalar doğrudan `/Applications` konumuna yerleştirilir.

---

### 12. Tıklageç — Finder sağ tık menüsü

```bash
brew tap skyeso/tap && brew install --cask skyeso/tap/tiklagec
```

Homebrew güven onayı isterse yalnızca bu cask için `brew trust --cask skyeso/tap/tiklagec` çalıştırıp kurulumu tekrarlayın.

Apple Silicon ve macOS 13 veya üzeri gerekir. Tıklageç’te **Eklentileri Yönet** düğmesiyle Finder eklentisini etkinleştirin. Ad-hoc imzalı bu sürüm için macOS ilk açılışta ek onay isteyebilir.

[Kaynak kod ve sürümler](https://github.com/skyeso/tiklagec-macos)

---

### 13. Simgeç — Menü çubuğundaki sistem denetimi simgesi

```bash
brew tap skyeso/tap && brew install --cask skyeso/tap/simgec
```

Homebrew ile kurulu sürümü güncellemek için `brew upgrade --cask skyeso/tap/simgec` çalıştırın.

**1.2** sürümünde “Oturum açınca yeniden uygula” seçeneğiyle menü çubuğu hazır olduğunda tercihinizi otomatik olarak uygulayabilirsiniz. Bu seçenek varsayılan olarak kapalıdır.

Apple Silicon ve macOS 27.3 veya üzeri gerekir. Simgeç yalnızca sistem denetimi simgesini hedefler. Simgeyi gizlediğinizde yeni uygulamaların denetim uyarısı da görünmez. Eski ayara dönmek için kaldırmadan önce **Geri al** düğmesini kullanın.

[Kaynak kod ve sürümler](https://github.com/skyeso/simgec-macos)

---

### 14. Rafgeç — Menü çubuğunda kalıcı dosya rafı

```bash
brew tap skyeso/tap && brew install --cask skyeso/tap/rafgec
```

Dosya, klasör ve görselleri menü çubuğundaki rafa sürükleyin. Uygulamayı kapatsanız veya Mac’i yeniden başlatsanız bile öğeler aynı sırayla geri gelir.

Güncellemek için `brew upgrade --cask skyeso/tap/rafgec` çalıştırın. Apple Silicon ve macOS 13 veya üzeri gerekir.

[Kaynak kod ve sürümler](https://github.com/skyeso/rafgec-macos)
