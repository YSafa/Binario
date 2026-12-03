# HANDOFF
_Son güncelleme: 2026-12-02_

## Şu anki hedef
Sürüm 1.2.0 (öğretici, sakin eğri, meydan okuma bölümleri). Sırada: B aşaması.

## Son oturumda yapılanlar
- Adım 2-12 (core, oyun, UI, kayıt, ikon, Android yayın hazırlığı) bitti ve push'landı
- Figma Make tasarımı (`design/figma-make/`) uyarlandı:
  - güneş → yıldız (kayıt kodu `S` aynı), oyun adı Celestial Grid, yeni ikon
  - koyu/açık tema (ayarlardan, kaydediliyor), Outfit + Space Mono fontları
  - cam kartlar, gradyan başlık, rozetler yeşil/kırmızı nabız, hata sallanması,
    bulanık kazanma katmanı, durum hapları, masaüstünde fare yardımı
  - hamle sayacı, baştan başla (geri alınabilir), sağ tık ters döngü
  - ses efektleri (audioplayers, WAV'lar tool/make_sounds.dart ile üretildi)
- Telefon geri bildirimi: hata 1 sn gecikmeli, kayma düzeltildi, istatistik penceresi,
  oyunda başlık yok, hamle = hücre başına 1, en az hamle rekoru
- 122 test geçiyor; Windows ve Galaxy A35 (release) üzerinde çalıştı

## Sıradaki adım
- B: bölüm listesi + bölüm başına rekorlar (tekrar oynama), "hatasız son ana dön" (geri al)
- C (en son, konuşulup netleşecek): oyun parası; geri al bölüm başına 5-10 ücretsiz sonra
  az ücret, ipucu 1 ücretsiz sonra ücretli, "hatasız son an" ücretli; parayla kozmetik
  (renk temaları, sembol setleri); gerçek parayla oyun parası satışı + 3 oyunda 1 reklam
  (Play Billing, AdMob, gizlilik politikası ve veri güvenliği formu değişir)
- Checkpoint fikri atlandı (yerine "hatasız son ana dön")
- APK: `dist/CelestialGrid-1.2.0.apk` (telefona koyulmadı; arkadaşlarda 1.0.0 var)
- Yayın: `docs/release-android.md`; öne çıkan görsel + ekran görüntüleri eksik

## Denenen ve işe yaramayanlar
- `.ps1` script çalıştırma — ExecutionPolicy kapalı
- Sandbox'ta `flutter pub add/get` — kullanıcı terminalinde çalıştır, sonra sandbox'ta `pub get`
- `android sdk list ndk` kalıbı eşleşmiyor; `sdk list --all` içinde paket adı `ndk/<sürüm>`
- shared_preferences async testte `setMockInitialValues` çalışmaz → InMemorySharedPreferencesAsync
- `dart format lib test` tüm dosyaları biçimlendiriyor → ilgisiz diff; sadece değişen dosyalara uygula
- Widget testinde ekran görüntüsü: tek `pump(800ms)` animasyonları başlatmaz, birkaç kare pump et
- Açık temada büyük/negatif spread'li BoxShadow keskin gri blok gibi görünüyordu → tek yumuşak gölge

## Açık sorular
- Zorluk seçimi ve "Solve" butonu Figma'da var ama kapsam dışı bırakıldı; istenir mi?
- Müzik (Figma'da ambient drone) eklenmedi; istenir mi?
