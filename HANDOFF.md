# HANDOFF
_Son güncelleme: 2026-12-26_

## Şu anki hedef
2.1.1 (24) yayında (26.12.2026, tam dağıtım).

## Son oturumda yapılanlar
- 26.12: AdMob ONAYLANDI ("Hazır"), telefonda ödüllü reklam açıldı (test cihazı: "Test Ad"). Gizlilik/hesap silme adresleri AdMob'da
  ve Play'de değişti, onaylandı (yeni: `ysafa.github.io/celestial-grid/...`). 2.1.1: kodla bölüm geri verme, küçük
  meydan okuma penceresi, günlük simgesi telefon saatiyle; 621 test. Test telefonu bu sürümde test reklamı görür
- Play'de herkese açık yorum/puan yok; testçilerin 5 yorumu (hepsi 5 yıldız) "Test geri bildirimleri"nde, gizli.
  Yeni yorum e-postaları açıldı. Testçi herkese açık yorum için testten ayrılmalı
- Üretim: 22 (2.1.0) onaylandı ve yayında (Play Store'da TR sayfa, 10+ indirme). Etiket `v2.1.0`
- AdMob: uygulama Play'e bağlandı (URL ile aranınca bulundu, paket adıyla bulunmadı). Doğrulama app-ads.txt
  bekliyor: `YSafa/YSafa.github.io` deposu açıldı (`app-ads.txt` + kısa sayfa, https://ysafa.github.io/app-ads.txt
  yayında), Play'de web sitesi https://ysafa.github.io yapıldı
- Telefon AdMob test cihazı (reklam kimliği ekrandan okundu). Telefondaki imza SHA-1 94:62…, SHA-256 24:7B:EA:26…
  Play Oyunlar + Firebase'de kayıtlı, Google Play bağlantısı 2.1.0'da çalışıyor. App Check: son 7 günde %98 doğrulanmış,
  %2 "invalid" → henüz Enforce edilmedi. Binario Pages derlemesi GitHub 503 yüzünden düştü, yeniden çalıştırıldı
- AdMob (24.12): app-ads.txt doğrulaması GEÇTİ, uygulama incelemesi ve hesap doğrulaması sürüyor (hesap üst sınırı
  ≈ 3 Ocak). Avrupa izin mesajı yayınlandı ("İzin vermeyin" bütün ülkelerde açık). Raporda 0 istek (telefondan istek gidiyor)
- 2.1.0+22 (`dist/CelestialGrid-2.1.0.aab`): günlük butonu sunucu cevabını bekliyor; bir
  telefonda bir gün bir deneme (profil değişince kilit); günlük sıralama ilk 100 + "Yardımcısız" rozeti; zor bölüm
  banner'ı yerine ilk seferde pencere, sonra ikon; Firebase'de bölüm sıralaması (`levelBoard`, ilk 25, sadece
  adlılar; kurallar + 2 dizin yüklendi, 40/40 emülatör testi); 84 dil; 616 test
- AdMob: uygulama (mağazada listelenmiyor olarak) + "Rewarded - star dust" + "Interstitial - after win" birimleri.
  Gerçek kimlikler sadece release'te, git dışı `lib/ad_ids.dart` + `android/admob.properties`; kimlikler git
  geçmişinden de silindi (force push). Kullanıcıya `dist/celestial-grid-ids.txt` verildi (Drive'a)
- Ödeme bilgileri girildi
- Play imza anahtarı döndürülmüştü (`94:62…`): yeni OAuth istemcisi + Play Oyunlar kimlik bilgisi, yayınlandı
- Türkçe mağaza girişi incelemeye gönderildi

## Sıradaki adım
0. 2.1.1 (24) 26.12'de yayına girdi, etiket `v2.1.1` atıldı. Test listesini kaldırma değişikliği incelemeye gönderildi;
   onaylanınca arkadaşlar herkese açık yorum yazabilir
1. Mağaza metni (binairo, takuzu, sudoku kelimeleri; EN + TR) 26.12'de test listesiyle birlikte incelemeye gönderildi.
   İkisi onaylanmadan yeni değişiklik gönderme (inceleme baştan başlar). Yapay zeka beyanı: "etiketleme" (kullanıcı kararı)
4. App Check → Enforce'tan ÖNCE: Firebase proje ayarlarına telefondaki imzanın SHA-256'sını ekle (Play Integrity
   bunu ister; şu an sadece izlemede, bir şey bozulmuyor), sonra istek grafiğine bak
5. İstersen TR ekran görüntüleri (Play ürün adlarının Türkçesi tamam)
6. Kullanıcı: IBAN deneme ödemesi gelince Ödeme profili'nde tutarı gir
- **2.1.2 planı** (yazıldı, başlamak için onay bekliyor; acelesi yok):
  1. Güncelleme penceresi: Play'de yeni sürüm varsa ana menüde "Güncelle / Sonra". İsteğe bağlı (in-app update, flexible):
     arkada iner, oyun arka plandayken kurulur. Bölümde çıkmaz, "Sonra" diyene 3 gün sorulmaz. FCM yok
  2. Sonucu paylaş: günlük kazanma ekranında düğme, telefonun paylaşım penceresi. Metin: tarih, süre, hamle, yardımcısız,
     seri, Play linki. Tahta/çözüm yok (yıldız-ay ızgarası cevabın kendisi). Emojiler kodda, çeviride değil
  3. Yorum penceresi: Google'ın kendisi (in-app review). En az 15 çözüm + ilk açılıştan 3 gün sonra, günlük kazanınca ya da
     rekorda; reklam veya bildirim sorusuyla aynı anda değil, bir sürümde en fazla bir deneme. Önce "beğendin mi" sorulmaz
  - Ortak: Play yoksa (GBox, Windows, USB kurulum) üçü de sessizce atlar; yeni kayıt anahtarı `allowList`'e; servisler
    sahte sürümlü (test/Windows); metinler TR+EN, sonra 84 dil; R8 sonrası telefonda dene
  - Bilinen sınır: güncelleme penceresi ilk kez 2.1.2'den SONRAKİ sürümde görünür; yorum penceresini Google her
    seferinde göstermez, denemek için Play'den (iç test) kurulum gerekir
- Sonraki sürümler (kullanıcı beğendi): arkadaşa meydan oku (karşı taraf o bölüme gelmemiş olabilir, çözülmeli), geçmiş
  günlükler (seri/sıralama yok), aylık takvim + rozet, sakin mod (süre gizli)
7. Fikirler: daha fazla tema, arka planda süs; bölüm sıralaması 25'ten fazla; rozet sadece ipucuna baksın
   (sunucuda hints ayrı alan gerekir)

## Denenen ve işe yaramayanlar
- GBox'ta Google Play bağlantısı çalışmıyor (kullanıcı bildirdi) → bulut kaydı yok. saskin böyle oynuyor: ilerlemesi yine
  giderse sıralamadaki bölümüne bak, `make_codes.mjs --level N` ile yeni kod ver, yeni satır gelince eskisini sil
- AdMob'da mağazada olmayan (kapalı test) uygulama aranınca bulunmaz → "listelenmiyor" ekle, sonra bağla
- AdMob GDPR mesajında Yayınla, uygulama Play'e bağlanmadan pasifti (hesap doğrulaması gerekmiyor)
- Play Oyunlar skor tablosu sadece giriş yapanlara ve sayfa başı 25 kişi → bölüm sıralaması Firestore'da
- İkinci servis kendi `signInAnonymously` yaparsa günlük servisle yarışıp ikinci anonim hesap açar
- FutureBuilder'a verilen Future, dinlenmeden hata verirse test "unhandled" der → `..ignore()`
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
