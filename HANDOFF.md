# HANDOFF
_Son güncelleme: 2026-12-05_

## Şu anki hedef
2.0 için yeni içerik planı: toz satın alma (Play Billing), hesap, günlük bulmaca, liderlik tablosu vb.
Önce konuşup plan çıkarılacak; bunlar CLAUDE.md'deki "Bilerek yok" kararlarını değiştiriyor ve sunucu ister.

## Son oturumda yapılanlar
- 1.9.0+16 derlendi (`dist/CelestialGrid-1.9.0.apk` + `.aab`), etiket `v1.9.0`, GitHub'da. 84 dil, ayarlardan
  dil seçimi, telefon diliyle açılış, sağdan sola diller (arayüz aynalanır, tahta değil)
- Kapalı test (Alpha, 16 testçi) 1.8.0 (15) ile sürüyor; testçilere güncelleme GİTMEYECEK (kullanıcı kararı)

## Sıradaki adım
1. 1.9.0 APK'yı telefon/tablette dene (Android'e dokunan derleme; Arapça dahil birkaç dil + bir bölüm)
2. Yeni içerik planı: her özellik için sorular → plan → onay. Konuşulacaklar: sunucu seçimi (ör. Firebase /
   Play Games Services), hesap gerekli mi, günlük bulmacanın seed'i (tarih → seed, çevrimdışı da çalışabilir),
   liderlik ölçütü (süre/hamle), hile koruması, gizlilik politikası + Play veri güvenliği formu güncellemesi
3. Play Billing yayınlarken: İçerik derecelendirme "dijital satın alma: Evet", Veri güvenliği "Satın alma geçmişi"
4. 14 gün dolunca Play Console → Üretime başvur (anket: test nasıl yapıldı, geri bildirim)
5. Yayından önce: AdMob gerçek kimlikler + test cihazları; `store/listing-tr.md` güncel değil (mağaza,
   yardımcılar, diller yok; veri güvenliği satırı yanlış), İngilizce ekran görüntüleri yok

## Denenen ve işe yaramayanlar
- perl `s|...|...|` deseninde `\|` alternation olur → `s{}{}` ya da Edit aracı
- Sandbox'ta node ve python yok; adb sandbox'tan "unauthorized" → kullanıcının terminal sekmesinde
- `run_in_terminal`: `$env:`, `if`, pipe kabul etmez; tam yolları açık yaz
- Şifre içeren dosyaları (key.properties) kullanıcı sıfırdan kendisi oluşturmalı (Claude'un yazdığı dosyadaki
  değişiklik Claude'a gösterilir)
- `flutter run` l10n dosyalarını yeniden üretir; derleme sürerken `git add` "short read" verir → bitmesini bekle
- `dart format lib test` ilgisiz core dosyalarını da biçimler → sadece değişen dosyaları biçimle
- Widget testlerinde art arda iki `tap` arasında `pump()` şart; gerçek `generateLevel` + `Isolate.run` sahte
  saatte bitmez → üreticiyi override et; ekran görüntüsünde `Text`'i `Material(transparency)` ile sar
- Çevirilerde Romence ţ (sedilla) yazı tipinde yok → ț; boş const map `<String, String>{}` yazılmalı

## Açık sorular
- Arka plan müziği, başarımlar
- Az konuşulan dillerin çevirileri anadili konuşan biri tarafından kontrol edilmedi
- Test sırasında solver/generator/zorluk değişirse bölümler değişir, testçilerin kaydı gider
