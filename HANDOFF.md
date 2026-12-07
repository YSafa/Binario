# HANDOFF
_Son güncelleme: 2026-12-07_

## Şu anki hedef
2.0: günlük bulmaca + bulut kaydı + kodlar + reklamsızlık. Kod bitti; 1.11.0 telefonda denenecek. Sonra gizlilik
politikası, Play Billing; çeviri ve veri güvenliği formu en sonda toplu (kapalı testçiler Türk).

## Son oturumda yapılanlar
- Release 1.10.0 telefonda çalıştı (R8 sorunsuz, Play'den inen ~30 MB). Google Play bağlantısı DÜZELDİ: yükleme
  anahtarının SHA-1'i (0D:48…8A:1D) Play Games kimlik bilgisi olarak eklendi. Dahili test kanalı atlandı
- Bulut kaydı (`game/cloud_save.dart`, `CloudSave`): Google Play'e bağlı profilde `profiles/{uid}.save`'e
  ilerleme, rekorlar, cüzdan, kozmetik, öğretici, reklamsızlık; değişiklikten 5 sn sonra + arka plana geçince.
  Bağlanınca farklı kayıt varsa seçim penceresi (hiç bölüm çözmemiş telefon sormadan alır)
- Reklamsızlık (`AdState.adFree`): geçiş reklamı yok, "reklam izle toz kazan" kalıyor; hiçbir seçimde kaybolmaz
- Kodlar (`core/codes.dart`, `game/codes.dart`, `ui/widgets/code_dialog.dart`): Mağaza → Kod kullan.
  `server/make_codes.mjs` üretir/listeler (`npm.cmd run codes -- --dust 500 --adfree --uses 1`), kodlar
  `server/codes/codes.txt` (git dışı). Windows'ta sahte kod `TEST-2345`
- Kurallar: profil adı isteğe bağlı (sıralama için şart), `save` şekli, kodlar. 35 emülatör testi, YÜKLÜ.
  584 Flutter testi. 1.11.0+18 commit + push, `dist/CelestialGrid-1.11.0.apk`
- 2026-12-07 telefonda 1.11.0 DENENDİ, ÇALIŞIYOR: gerçek kod (N378-MQT7, 1/1 kullanıldı), Google Play bağlama,
  bulut kaydı (sunucuda bölüm 4, 695 toz, adFree), kaldır-kur-Bağla → sormadan geri geldi (yeni telefon)

## Sıradaki adım
1. ÜRETİMDEN ÖNCE ŞART: Play uygulama imzalama anahtarının SHA-1'i Play Games kimlik bilgisine + Firebase'e
2. Gizlilik politikası: Firebase, profil adı, bulut kaydı, kodlar (uses/{uid} hesap silinince kalır), Google
   Play satın almaları, hesap silme. Kullanıcı Play Console'da ödeme profilini açacak (Billing için)
3. Play Billing: toz paketleri + "Reklamları kaldır" (aynı `adFree` alanı). Sorular S10-S12
4. En sonda: yeni metinlerin 82 dile çevirisi, veri güvenliği formu, sürüm 2.0.0, mağaza metni, App Check → Enforce
5. 14 gün dolunca Üretime başvur; yayından önce AdMob gerçek kimlikler, `store/listing-tr.md` güncelle
6. Sonra: Ayarlarda "Bağlantıyı kes / Hesap değiştir" (Firebase oturumunu kapatır; hesap Play Oyunlar
   uygulamasından değişir, sonra Bağla → o hesabın profili + seçim penceresi). README'deki "Tango" ifadesini markasız yap

## Denenen ve işe yaramayanlar
- Firestore emülatörü dizin istemez; gerçek Firestore'da eşitlik + aralık sorguları bileşik dizin ister
- Hata kodlarını yutma: `_call` her Firebase hatasını loglar (`adb logcat -s flutter`, satırlar "Daily:" ile)
- Play Games `DEVELOPER_ERROR`: logda "Cert SHA1" satırı imzayı yazar; o SHA-1 kimlik bilgisinde olmalı
- `adb logcat > dosya` PowerShell'de UTF-16 yazar → okurken `iconv -f utf-16 -t utf-8`
- PowerShell `>` ikili dosyayı bozar → ekran görüntüsü: `adb shell screencap` + `adb pull`
- `flutter run` sekmesine komut gönderilemez (r/R yok) → sekmeyi kapatıp yeniden `flutter run`
- `run_in_terminal`: `$env:`, pipe, ASCII dışı karakter kabul etmez; kullanıcının yazdığı sekmeye komut gönderilemez
- Bash'te `node -e "..."` içinde ters tırnak komut olarak çalışır → metin için Edit aracı ya da heredoc dosyası
- arb dosyalarına toplu ekleme: JSON.stringify biçimi bozar → satır satır ekleyen betik (her dil + tr meta)
- Emülatör testinde başka kullanıcı adına yazan yardımcı fonksiyon kural hatası gibi görünür → uid'yi geçir
- PowerShell .ps1 çalıştırmaz → `npm.cmd`, `npx.cmd`; Windows ilk derlemesi ~10 dk, LNK4099 zararsız
- Widget testinde ListView altındaki düğmeler çizilmez → `tester.view.physicalSize` ile uzun ekran
- `dart format lib test` ilgisiz dosyaları da biçimler → sadece değişen dosyaları biçimle

## Açık sorular
- Toz paketleri ve fiyatlar, "Reklamları kaldır" fiyatı, satın alma doğrulaması (sadece cihazda önerildi)
- Arka plan müziği, başarımlar; az konuşulan dillerin çevirileri anadili konuşan biri tarafından kontrol edilmedi
