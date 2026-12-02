# HANDOFF
_Son güncelleme: 2026-12-02_

## Şu anki hedef
İlk sürüm kodu tamam (adım 2-12). Sırada: kullanıcı testi + Play Console'da test yayını.

## Son oturumda yapılanlar
- core: model, rules, logic_solver (5 teknik), seeded_random, difficulty, generator, levels
- game: GameController (hamle, geri al, ipucu, duraklatılabilir süre, otomatik kayıt),
  hints (önce kural ihlali → yanlış hücre → mantık adımı → göster), progress (istatistik)
- ui: ana menü + istatistik, oyun ekranı, ipucu paneli, kazanma paneli, "Zor bölüm!" şeridi,
  animasyonlar, sıcak tema, ikon (Android + Windows + store/icon-512.png)
- storage: shared_preferences (SharedPreferencesWithCache)
- Android: key.properties ile imzalama, gizlilik politikası, mağaza metni, yayın rehberi
- 107 test geçiyor, analyze temiz; Windows debug ve Android release (.aab) derlendi
- Ölçüm: bölüm üretimi medyan ~8 ms, en kötü ~46 ms

## Sıradaki adım
- Kullanıcı Windows ve telefonda oynasın; geri bildirime göre ayar (zorluk eğrisi,
  ipucu metinleri, renkler). Figma tasarımı gelirse 11. adım görselleri ona uyarlanır.
- Yayın: `docs/release-android.md` (anahtar oluştur, key.properties, Pages'te gizlilik
  politikası, Play Console dahili test). Öne çıkan görsel + ekran görüntüleri eksik.

## Denenen ve işe yaramayanlar
- `.ps1` script çalıştırma — ExecutionPolicy kapalı
- Sandbox'lı kabukta `flutter pub add/get` — paketler kullanıcı tarafında görünmez;
  kullanıcının terminalinde çalıştır (sonra sandbox'ta da `flutter pub get`)
- `android sdk list ndk` — kalıp eşleşmiyor; `sdk list --all` çıktısında paket adı `ndk/<sürüm>`
- shared_preferences async API testte `setMockInitialValues` ile çalışmaz;
  `SharedPreferencesAsyncPlatform.instance = InMemorySharedPreferencesAsync.empty()` gerekir

## Açık sorular
- UI dili Türkçe seçildi (kullanıcı yokken); İngilizce de istenir mi?
- Varsayılan ayarda bölümlerin %79'u satır analizi istiyor; 21+ bölümler fazla zor mu?
