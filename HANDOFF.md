# HANDOFF
_Son güncelleme: 2026-12-08_

## Şu anki hedef
2.0.0 onaylandı, kapalı testte (Alpha) yayında. Telefonda dene; 14 gün dolunca (≈ 2026-12-20) üretime başvur.

## Son oturumda yapılanlar
- 1.13.0: günlük bulmaca bildirimi (çözümden 24 sa sonra, gece → 09:00), telefonda `dumpsys alarm` ile doğrulandı
- Reklamlar sadece gösterilecekken isteniyor; Ayarlar'da Google Play bağlantısını kesme; README markasız
- remove_ads ₺69,90 (Play'de de). 2.0 metinleri 82 dile çevrildi (paralel ajanlar), 605 test geçiyor
- Play signing SHA-1 Play Games + Firebase'de zaten vardı (eski "üretimden önce şart" maddesi kapandı)
- Veri güvenliği formu 2.0'a göre (ad, kullanıcı kimliği, işlem geçmişi, diğer işlemler; anonim hesap + silme URL'si)
- 2.0.0+21: CHANGELOG, `store/listing-*.md`, yeni ekran görüntüleri (TR + `docs/screenshots/en/`, günlük/sıralama/
  mağaza dahil), AAB `dist/CelestialGrid-2.0.0.aab`. Play: kapalı test (Alpha) sürümü + sürüm notları + İngilizce
  mağaza metni + 7 EN görüntü + veri güvenliği → 8 Aralık'ta onaylandı ve yayınlandı
- Türkçe (tr-TR) mağaza girişi (görselsiz, EN görüntüler kullanılır) 2.0.0 onayından sonra incelemeye gönderildi
- Günlük bulmaca stoku: son gün 2027-12-05 (362 gün)

## Sıradaki adım
1. Türkçe giriş onayını bekle (istersen sonra `docs/screenshots/*.png` TR görüntülerini ekle)
2. Telefonda Play'den 2.0.0'a güncelle, günlük + satın alma + bulut kaydını dene
3. Testerlar sürümü aldıktan sonra Firebase'de App Check isteklerine bak → Enforce
4. ≈ 2026-12-20: Kontrol paneli → Üretime başvur (12 tester × 14 gün; 08.12'de 2. gündü). Yayından önce AdMob
   gerçek kimlikler (test cihazı ekleyerek), Play ürün adlarının Türkçesi (ürün → Çevirileri yönet)
5. Kullanıcı: IBAN deneme ödemesi gelince Ödeme profili'nde tutarı gir
6. Sonraki sürüm (açık hata): günlüğü anonim hesapla çözüp Google Play'e bağlayınca, Play hesabının eski profiline
   geçiliyor (`linkGooglePlay` → credential-already-in-use → signIn) ve aynı günün bulmacası tekrar oynanabiliyor;
   sıralamada aynı kişi iki satır olabilir. Öneri: cihazda o günün denemesi başladıysa (daily.v1) hesap değişse de
   yeni deneme açma, eski sonucu göster. Bağlarken soru çıkmaması normal (sadece kayıtlar farklıysa sorar)

## Denenen ve işe yaramayanlar
- Play Games `DEVELOPER_ERROR`: logda "Cert SHA1" satırı imzayı yazar; o SHA-1 kimlik bilgisinde olmalı. Play
  imza anahtarını döndürdü: 2.0.0 `94:62…` ile imzalı (Console'da görünmüyor) → ayrı OAuth istemcisi + kimlik bilgisi
- Play'den kurulan sürüm (Play imzası) ile USB'li sürüm (yükleme anahtarı) üst üste kurulmaz → önce kaldır
- `flutter build` "insufficient memory" → ağır programları kapat. androidx.core 1.19 → `compileSdk = 37`
- in_app_purchase `autoConsume` teslimattan ÖNCE tüketir → `autoConsume: false`, teslimattan sonra consumePurchase
- Font testi emojiyi bulamaz → çeviri/bildirim metinlerinde emoji yok. gen-l10n `=1` + `one` birlikte uyarı verir
- `adb logcat > dosya` PowerShell'de UTF-16 → `iconv -f utf-16 -t utf-8`
- `run_in_terminal`: `$env:`, pipe, ASCII dışı karakter kabul etmez. Sandbox'ta ağ yok (git push çalışıyor)
- Bash'te `node -e` içinde ters tırnak çalışır → heredoc'la betik dosyası. `python` yok, `py` var
- Dosyalar CRLF: sed/JS ile çok satırlı değiştirme tutmayabilir → Edit aracı
- Play Console: yazmak metni ikiler → `form_input`; dosya yükleme panelden yapılamaz → kullanıcı yükler;
  sayfa tıklamada panoya yazabiliyor (kullanıcıyı uyar). `.../main-store-listing` adresi yok → `store-listings/default/edit`
- Ekran görüntüsünde kazanma panelindeki buton tembel listede çizilmez → menüden ilerle
- `dart format lib test` ilgisiz dosyaları biçimler → sadece değişen dosyalar

## Açık sorular
- Arka plan müziği, başarımlar; az konuşulan dillerin çevirileri anadili konuşan biri tarafından kontrol edilmedi
