# HANDOFF
_Son güncelleme: 2026-12-02_

## Şu anki hedef
Figma uyarlaması tamam ("Celestial Grid"). Sırada: kullanıcı denemesi, ince ayar, test yayını.

## Son oturumda yapılanlar
- Adım 2-12 (core, oyun, UI, kayıt, ikon, Android yayın hazırlığı) bitti ve push'landı
- Figma Make tasarımı (`design/figma-make/`) uyarlandı:
  - güneş → yıldız (kayıt kodu `S` aynı), oyun adı Celestial Grid, yeni ikon
  - koyu/açık tema (ayarlardan, kaydediliyor), Outfit + Space Mono fontları
  - cam kartlar, gradyan başlık, rozetler yeşil/kırmızı nabız, hata sallanması,
    bulanık kazanma katmanı, durum hapları, masaüstünde fare yardımı
  - hamle sayacı, baştan başla (geri alınabilir), sağ tık ters döngü
  - ses efektleri (audioplayers, WAV'lar tool/make_sounds.dart ile üretildi)
- 112 test geçiyor, analyze temiz; Windows'ta çalıştırıldı (hatasız)

## Sıradaki adım
- Kullanıcı geri bildirimi: renk/ölçü, ses seviyesi, zorluk eğrisi (21+ bölümler zor mu?)
- Telefonda dene (`flutter run -d <cihaz>`); Android'de ses ve fontları kontrol et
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
