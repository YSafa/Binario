# HANDOFF
_Son güncelleme: 2026-12-07_

## Şu anki hedef
2.0: günlük bulmaca + liderlik tablosu + seri + profil (Firebase, Spark planı). Kod bitti; debug ve release
telefonda denendi. Sırada Adım 7 (çeviri, gizlilik, sürüm 2.0.0), ardından Play Billing.

## Son oturumda yapılanlar (Galaxy A35)
- 1.10.0+17 derlendi (`dist/CelestialGrid-1.10.0.aab` 66 MB, `.apk` 65 MB); AAB Play DAHİLİ test kanalında
  (sadece "BEN" listesi, kapalı testteki testçilere gitmez). Play henüz dağıtmadı: Play Store 1.8.0 kurdu
- Release APK USB ile kuruldu (yükleme anahtarı imzalı): açılıyor, R8 çökmesi yok, günlük sıralama açılıyor.
  APK'da 3 ABI var (~20 MB her biri); Play'den inen boyut ~30 MB
- Google Play bağlantısı ÇALIŞIYOR. Neden: yükleme anahtarının SHA-1'i Play Games Android kimlik bilgilerinde
  yoktu; kullanıcı yeni kimlik bilgisi + OAuth istemcisi ekledi. Debug'daki `NOT_FOUND` (oyuncu yok) da geçti
- Açılışta `profiles/<uid>` yazımı PERMISSION_DENIED: profil adı yokken seri kaydı (`_syncStreak`), beklenen

## Sıradaki adım
1. Play dahili test sürümü telefona gelince (önce USB'li release'i kaldır: imza farklı) Google Play bağlantısını
   dene; Play uygulama imzalama anahtarının SHA-1'i de Play Games kimlik bilgisi olmalı
2. Adım 7: yeni metinlerin 82 dile çevirisi, gizlilik politikası (Firebase, profil adı, web'den hesap silme),
   Play veri güvenliği formu, sürüm 2.0.0 (pubspec + version.dart + CHANGELOG), mağaza metni
3. Her şey çalışınca App Check → Enforce
4. Toz satın alma + "Reklamları kaldır" (Play Billing): soruları sonra konuşacağız (S10-S12)
5. 14 gün dolunca Üretime başvur; yayından önce AdMob gerçek kimlikler, `store/listing-tr.md` güncelle

## Denenen ve işe yaramayanlar
- Firestore emülatörü dizin istemez; gerçek Firestore'da eşitlik + aralık sorguları bileşik dizin ister
- Hata kodlarını yutma: `_call` her Firebase hatasını loglar (`adb logcat -s flutter`, satırlar "Daily:" ile)
- `adb logcat -d -t N -s tag` beklenen satırı vermeyebilir → `-T "AA-GG SS:DD:ss.000"` ile zamandan sonrası
- `flutter run` sekmesine komut gönderilemez (r/R yok) → sekmeyi kapatıp yeniden `flutter run`
- PowerShell `>` ikili dosyayı bozar → ekran görüntüsü: `adb shell screencap` + `adb pull`
- `adb logcat > dosya` PowerShell'de UTF-16 yazar → okurken `iconv -f utf-16 -t utf-8`
- Play Games hatası `DEVELOPER_ERROR` ise logda "Cert SHA1" satırı imzayı yazar; o SHA-1 kimlik bilgisinde olmalı
- perl `s{}{}` değiştirmesinde dengesiz `{}` ya da `\b` (backspace olur!) bozar → Edit aracı kullan
- `run_in_terminal`: `$env:`, pipe, ASCII dışı karakter kabul etmez; kullanıcının yazdığı sekmeye komut gönderilemez
- PowerShell .ps1 çalıştırmaz → `npm.cmd`, `npx.cmd`; Node kurulduktan sonra açılan yeni sekme PATH'i görür
- Windows derlemesi Firebase C++ SDK'sını indirir: ilk derleme ~10 dk, LNK4099 uyarıları zararsız
- Widget testinde ListView altındaki düğmeler çizilmez → `tester.view.physicalSize` ile uzun ekran
- `dart format lib test` ilgisiz dosyaları da biçimler → sadece değişen dosyaları biçimle
- Gizli anahtar ekran görüntüsüne girerse anahtarı yenile

## Açık sorular
- Toz satın alma: paketler ve fiyatlar, "Reklamları kaldır", doğrulama (sadece cihazda önerildi)
- Arka plan müziği, başarımlar; az konuşulan dillerin çevirileri anadili konuşan biri tarafından kontrol edilmedi
