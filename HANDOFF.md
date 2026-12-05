# HANDOFF
_Son güncelleme: 2026-12-05_

## Şu anki hedef
1.9.0: dil desteği (önce İngilizce, sonra başka diller; oyun global olacak). Bu sırada kapalı test 14 gün sürüyor.

## Son oturumda yapılanlar
- Yükleme anahtarı `C:\Users\safat\binario-upload.jks` + `android/key.properties` (alias `upload`) hazır;
  1.8.0+15 AAB bununla imzalandı. Play App Signing açık (anahtar kaybolursa Google'dan sıfırlatılabilir)
- Play Console: uygulama oluşturuldu (varsayılan dil en-US, ad "Celestial Grid: Stars & Moons"), formlar tamam:
  reklam evet + reklam kimliği beyanı, veri güvenliği (yaklaşık konum, uygulama etkileşimleri, teşhis, cihaz
  kimlikleri; toplanır + paylaşılır), hedef kitle 13+, tüccar evet, AI öğe etiketi yok, PC form faktörü kaldırıldı
- Gizlilik politikası GitHub Pages'te (main `/docs`): https://ysafa.github.io/Binario/privacy-policy
- Dahili test + kapalı test (Alpha, Türkiye) 1.8.0 (15) incelemeye gönderildi; 16 testçi katıldı
- İngilizce mağaza metni `store/listing-en.md`

## Sıradaki adım
1. 1.9.0 dil desteği: planı kullanıcıya anlat, onay al, sonra uygula
2. Kullanıcı kararı: test sırasında testçilere güncelleme GİTMEYECEK; yeni sürümleri kullanıcı kendi
   bilgisayar/tabletinde dener, toplu güncelleme yayından sonra
3. 14 gün dolunca Play Console → Üretime başvur (anket: test nasıl yapıldı, geri bildirim)
4. Yayından hemen önce: AdMob hesabı + gerçek kimlikler. Türkçe mağaza çevirisi (`store/listing-tr.md` eski:
   mağaza/yardımcılar yok, veri güvenliği satırı yanlış; güncellenip Play'e çeviri olarak eklenecek)
5. Sonra C3b (Play Billing; yayınlarken Play'de İçerik derecelendirme "dijital satın alma: Evet" + Veri
   güvenliği "Satın alma geçmişi" güncellenecek)

## Denenen ve işe yaramayanlar
- perl `s|...|...|` deseninde `\|` alternation olur, eşleşme dosyanın başına yazar → `s{}{}` ya da Edit aracı;
  Türkçe karakter ve `{}` içeren uzun değişikliklerde doğrudan Edit/Write kullan
- Sandbox'ta node ve python yok; dosya değişikliği için Edit/Write
- Sandbox'tan adb → "unauthorized"; adb'yi kullanıcının terminal sekmesinde çalıştır
- `run_in_terminal`: `$env:`, `if`, pipe kabul etmez; tam yolları açık yaz. Kullanıcının yazdığı sekme tekrar kullanılamaz
- Claude'un yazdığı bir dosyayı kullanıcı düzenlerse değişiklik Claude'a gösterilir → şifre içeren dosyaları
  (key.properties) kullanıcı sıfırdan kendisi oluşturmalı
- Widget testlerinde art arda iki `tap` arasında `pump()` yoksa ikinci dokunuş eski değeri kullanır;
  rota açılınca önce `pump()` sonra `pump(süre)`
- Testte gerçek `generateLevel` + `Isolate.run` sahte saatte bitmez → testte üreticiyi override et
- Ekran görüntüsü aracında `Text`'ler `Material` dışında sarı alt çizgi alır → `Material(transparency)` sar

## Açık sorular
- Arka plan müziği, başarımlar (dil desteğinden sonra)
- Mağaza açılınca: gerçek AdMob kimlikleri + test cihazları, başlangıç tozu 150 kalacak mı
- Test sırasında solver/generator/zorluk değişirse bölümler değişir, testçilerin kaydı gider
