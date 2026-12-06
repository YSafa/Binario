# HANDOFF
_Son güncelleme: 2026-12-07_

## Şu anki hedef
2.0: günlük bulmaca + liderlik tablosu + seri + profil (Firebase, Spark planı). Kod bitti ve telefonda (debug)
denendi; Google Play bağlantısı ve release APK kaldı. Sonra Adım 7 (çeviri, gizlilik, sürüm), ardından Play Billing.

## Son oturumda yapılanlar (telefon testi, Galaxy A35, debug)
- 1.8.0 kaldırıldı; Android otomatik yedeği eski ilerlemeyi geri yükledi (o yüzden bölüm 7'den başladı)
- ÇALIŞIYOR: günlüğü çözme + gönderme, sıralama (bugün/dün), seri, dondurma (satın alma, saat ileri alınınca
  gösterimde düşüp geri gelmesi), profil adı, dünün ilk 3 ödülü, hesap silme (seri + sıralama satırı gitti)
- Düzeltilenler: Firebase'de anonim giriş kapalıydı (açıldı); sıra hesabı emülatörün kontrol etmediği bileşik
  dizinler istiyordu → satırda tek `key` ("saniye-hamle-yardımcı") + tek (key, submittedAt) dizini; sunucu
  hataları artık kodlarıyla görünür ("internet yok" sadece ağ hatasında); saat ileri alınarak açık günün ödülü
  alınamaz (önce sunucudan bugünün bulmacası istenir). 27 emülatör testi, kurallar + dizin YÜKLÜ
- App Check debug token'ı kaydedildi (CLI ile). Play Oyun Hizmetleri yapılandırması YAYINLANDI (açıklama,
  Puzzle kategorisi, simge, özellik grafiği eklendi); debug ve upload Android kimlik bilgileri eklendi
- Bugünün (2026-12-06) test satırları silinip yeniden gönderildi; sonra hesap silme testiyle temizlendi

## Sıradaki adım
1. Google Play bağlantısı: `failed_to_authenticate` / `DEVELOPER_ERROR`. Paket, debug SHA-1 ve App ID doğru
   (Play Games logu doğruladı), hesap seçme ekranı çıkıyor. Muhtemelen yeni kimlik bilgisinin etkinleşmesi ya
   da Google Play Hizmetleri önbelleği → yeniden dene. Olmazsa: Play Console'daki 3 Android kimlik bilgisinin
   doğru OAuth istemcilerine bağlı olduğunu kontrol et, ya da dahili test kanalına AAB yükleyip Play imzalı
   sürümle dene (logda ayrıntı: `adb logcat -s "PlayGamesServices[SignInAuthenticator]"`)
2. Release APK'yı telefonda dene (R8 + Firebase); boyutunu kontrol et (debug APK 182 MB normal).
   Kullanıcı onayladı: gerekirse Play'in DAHİLİ test kanalına yükle (sadece dahili test listesi alır; kapalı
   testteki 16 testçiye gitmez, 14 günü etkilemez). Sürümü artır (CLAUDE.md "Sürüm" kuralı), AAB'yi kullanıcı yükler
3. Adım 7: yeni metinlerin 82 dile çevirisi, gizlilik politikası (Firebase, profil adı, web'den hesap silme),
   Play veri güvenliği formu, sürüm 2.0.0 (pubspec + version.dart + CHANGELOG), mağaza metni
4. Her şey çalışınca App Check → Enforce
5. Toz satın alma + "Reklamları kaldır" (Play Billing): soruları sonra konuşacağız (S10-S12)
6. 14 gün dolunca Üretime başvur; yayından önce AdMob gerçek kimlikler, `store/listing-tr.md` güncelle

## Denenen ve işe yaramayanlar
- Firestore emülatörü dizin istemez; gerçek Firestore'da eşitlik + aralık sorguları bileşik dizin ister
- Hata kodlarını yutma: `_call` her Firebase hatasını loglar (`adb logcat -s flutter`, satırlar "Daily:" ile)
- `adb logcat -d -t N -s tag` beklenen satırı vermeyebilir → `-T "AA-GG SS:DD:ss.000"` ile zamandan sonrası
- `flutter run` sekmesine komut gönderilemez (r/R yok) → sekmeyi kapatıp yeniden `flutter run`
- PowerShell `>` ikili dosyayı bozar → ekran görüntüsü: `adb shell screencap` + `adb pull`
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
