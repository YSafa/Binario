# HANDOFF
_Son güncelleme: 2026-12-07_

## Şu anki hedef
2.0: günlük bulmaca, bulut kaydı, kodlar, reklamsızlık ve Play Billing kodda bitti ve telefonda çalıştı. Kalan:
toplu çeviri + veri güvenliği formu + 2.0.0, sonra üretime başvuru.

## Son oturumda yapılanlar
- 1.11.0 telefonda denendi: gerçek kod, Google Play bağlama, bulut kaydı, kaldır-kur-Bağla → hepsi çalışıyor
- Gizlilik politikası 2.0 için yeniden yazıldı (TR+EN, iletişim ysafayildirim@gmail.com) + `docs/delete-account.md`
  (Play'in "web'den hesap silme" adresi) + `server/delete_account.mjs` (e-postayla gelen talep: `--name`, `--yes`).
  İkisi de yayında: ysafa.github.io/Binario/privacy-policy ve /delete-account
- Play Billing (`game/purchases.dart`, `game/play_purchase_service.dart`, `ui/widgets/dust_shop.dart`): Mağaza →
  TOZ sekmesi. Önce teslim, sonra tüket; teslim edilen siparişler `purchases.v1`; remove_ads açılışta geri yüklenir
- Play Console: ödeme profili açık (IBAN "Doğrulama bekleniyor"), %15 hizmet ücreti kaydı tamam, 1.12.0+19 dahili
  testte, 5 ürün etkin (dust_500/1500/4000/10000, remove_ads; dünya 0,99/2,99/5,99/12,99/2,99 $, Türkiye
  ₺29,99/79,99/179,99/379,99/99,99 — Play'in TR önerisinin ~yarısı, bilinçli). "BEN" listesi lisans testçisi.
  Telefonda (USB'li 1.12.0) test satın alması ÇALIŞTI
- Mağaza sekmeleri küçülmüyor, yana kayıyor (19b0012). Telefondaki 1.12.0'da yok, sonraki derlemede gelir

## Sıradaki adım
1. ÜRETİMDEN ÖNCE ŞART: Play uygulama imzalama anahtarının SHA-1'i Play Games kimlik bilgisine + Firebase'e
2. Kullanıcı: deneme ödemesi gelince Ödeme profili → Ödeme yöntemleri'nde tutarı gir (IBAN doğrulaması)
3. Toplu: yeni metinlerin 82 dile çevirisi, ürünlerin Türkçe adları (Play → ürün → Çevirileri yönet), veri
   güvenliği formu (hesap silme URL'si dahil), sürüm 2.0.0, mağaza metni, App Check → Enforce
4. 14 gün dolunca Üretime başvur; yayından önce AdMob gerçek kimlikler, `store/listing-tr.md` güncelle
5. Sonra: Ayarlarda "Bağlantıyı kes / Hesap değiştir"; README'deki "Tango" ifadesini markasız yap; CLAUDE.md'yi
   80 satıra indir

## Denenen ve işe yaramayanlar
- Firestore emülatörü dizin istemez; gerçek Firestore'da eşitlik + aralık sorguları bileşik dizin ister
- Play Games `DEVELOPER_ERROR`: logda "Cert SHA1" satırı imzayı yazar; o SHA-1 kimlik bilgisinde olmalı
- Play'den kurulan sürüm (Play imzası) ile USB'li sürüm (yükleme anahtarı) üst üste kurulmaz → önce kaldır
- `flutter build` "insufficient memory" ile çökerse: oyun/ağır programları kapat (Gradle 8 GB ayırmak istiyor)
- in_app_purchase `autoConsume` teslimattan ÖNCE tüketir → `autoConsume: false`, teslimattan sonra consumePurchase
- Play Console'da ürün ad/açıklaması varsayılan dilde (en-US) girilir; açıklama en az 50 karakter
- `adb logcat > dosya` PowerShell'de UTF-16 yazar → okurken `iconv -f utf-16 -t utf-8`
- `run_in_terminal`: `$env:`, pipe, ASCII dışı karakter kabul etmez; kullanıcının yazdığı sekmeye komut gönderilemez
- Bash'te `node -e "..."` içinde ters tırnak komut olarak çalışır → metni heredoc'la betik dosyasına yaz
- arb dosyalarına toplu ekleme: JSON.stringify biçimi bozar → satır satır ekleyen betik (her dil + tr meta)
- Emülatör testinde başka kullanıcı adına yazan yardımcı fonksiyon kural hatası gibi görünür → uid'yi geçir
- PowerShell .ps1 çalıştırmaz → `npm.cmd`, `npx.cmd`; Windows ilk derlemesi ~10 dk, LNK4099 zararsız
- `dart format lib test` ilgisiz dosyaları da biçimler → sadece değişen dosyaları biçimle

## Açık sorular
- Arka plan müziği, başarımlar; az konuşulan dillerin çevirileri anadili konuşan biri tarafından kontrol edilmedi
