# HANDOFF
_Son güncelleme: 2026-12-06_

## Şu anki hedef
2.0: günlük bulmaca + liderlik tablosu + seri + profil (Firebase, Spark planı). Adım 1-6 kodu bitti, commit'li;
telefonda denenmedi. Sonra Adım 7 (çeviri, gizlilik, sürüm), ardından toz satın alma (Play Billing).

## Son oturumda yapılanlar
- Plan ve kararlar konuşuldu (CLAUDE.md "Kalıcı kararlar"a taşındı). Firebase konsolu kuruldu (Spark, Firestore
  europe-west1, anonim + Play Games girişi, OAuth rıza ekranı yayında, App Check kayıtlı, Play Integrity bağlı)
- core: `daily.dart`, `daily_puzzles.dart`; game: `daily_controller.dart`, `daily_service.dart` (+Fake),
  `firebase_daily_service.dart`; ui: günlük butonu, oyun ekranı günlük modu, sıralama ekranı, seri sayacı,
  ödül penceresi, mağazada dondurma, ayarlarda profil adı / Google Play'e bağla / hesabımı sil
- `server/`: kurallar + dizin YÜKLENDİ, 365 günlük bulmaca YÜKLENDİ (2026-12-06 .. 2027-12-05), 26 emülatör testi
- Node v26 kuruldu; Firebase CLI hem global hem `server/` paketlerinde. 555 Flutter testi geçiyor
- README güncellendi

## Sıradaki adım
1. Telefon testi (Galaxy A35, USB): `flutter run` → logdaki App Check debug token'ı Firebase'e ekle (kılavuz
   bölüm 10) → günlüğü çöz, sıralama, Google Play'e bağla, hesap sil. Sonra release APK ile tekrar dene
   (Play'den gelmeyen APK'da Play Integrity "tanınmayan sürüm" verebilir; Enforce kapalıyken sorun değil)
2. Adım 7: yeni metinlerin 82 dile çevirisi (şu an İngilizce yer tutucu), gizlilik politikası (Firebase,
   profil adı, web'den hesap silme yolu), Play veri güvenliği formu, CLAUDE.md "Bilerek yok" satırı,
   sürüm 2.0.0 (pubspec + version.dart + CHANGELOG), mağaza metni
3. Her şey çalışınca: App Check → Enforce; Play Oyun Hizmetleri → "İncele ve yayınla"
4. Toz satın alma + "Reklamları kaldır" (Play Billing): soruları sonra konuşacağız (S10-S12)
5. 14 gün dolunca Üretime başvur; yayından önce AdMob gerçek kimlikler, `store/listing-tr.md` güncelle

## Denenen ve işe yaramayanlar
- perl `s{}{}` değiştirmesinde dengesiz `{}` ya da `\b` (backspace olur!) bozar → Edit aracı kullan
- `run_in_terminal`: `$env:`, pipe, ASCII dışı karakter kabul etmez; kullanıcının yazdığı sekmeye komut gönderilemez
- PowerShell .ps1 çalıştırmaz → `npm.cmd`, `npx.cmd`; Node kurulduktan sonra açılan yeni sekme PATH'i görür
- npm 11 install script'lerini çalıştırmaz (re2, protobufjs uyarısı) → emülatör testleri yine de çalışıyor
- Windows derlemesi Firebase C++ SDK'sını indirir: ilk derleme ~10 dk, LNK4099 uyarıları zararsız
- `flutter analyze` `server/node_modules` içindeki Dart şablonlarını tarıyordu → analysis_options'ta hariç
- Widget testinde ListView altındaki düğmeler çizilmez → `tester.view.physicalSize` ile uzun ekran
- `flutter run` l10n dosyalarını yeniden üretir; derleme sürerken `git add` "short read" verir → bitmesini bekle
- `dart format lib test` ilgisiz dosyaları da biçimler → sadece değişen dosyaları biçimle
- Şifre içeren dosyaları kullanıcı kendisi oluşturmalı; gizli anahtar ekran görüntüsüne girerse anahtarı yenile

## Açık sorular
- Toz satın alma: paketler ve fiyatlar, "Reklamları kaldır", doğrulama (sadece cihazda önerildi)
- Arka plan müziği, başarımlar; az konuşulan dillerin çevirileri anadili konuşan biri tarafından kontrol edilmedi
