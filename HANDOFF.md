# HANDOFF
_Son güncelleme: 2026-12-05_

## Şu anki hedef
1.8.0'ı Google Play kapalı test kanalına yüklemek (Play Console hesabı açık ve doğrulanmış).

## Son oturumda yapılanlar
- 1.6.0–1.8.0 yayınlandı (etiketler GitHub'da, APK'lar `dist/`): yükleme ekranı, 64 Figma şekli + 37 renk,
  envanter, test reklamları (C3a), %10 kolay zorluk, kasma düzeltmeleri, açılış çökmesi (R8), müzik
  kesilmesi, sayfa geçişi, titreşim, Yardımcılar mağazası + Hatasız hakkı, yardımcı öğreten öğretici, 6 tema
- Mağaza görselleri hazır: `store/feature-graphic.png`, `docs/screenshots/*` (1080x2160)
- 1.8.0 telefonda henüz denenmedi (telefon bağlı değildi): titreşim ve yeni öğretici gerçek cihazda bakılmalı

## Sıradaki adım
1. Yükleme anahtarı: `keytool`'u kullanıcının terminal sekmesinde başlat (şifreyi KULLANICI yazar, Claude
   görmez/girmez):
   `& "C:\Program Files\Android\Android Studio\jbr\bin\keytool.exe" -genkey -v -keystore C:\Users\safat\binario-upload.jks -keyalg RSA -keysize 2048 -validity 10000 -alias upload`
2. Kullanıcı `android/key.properties` yazar (şablon `docs/release-android.md` §2). Yedek almasını hatırlat
3. `flutter build appbundle --release` (kullanıcı terminali) → `build/app/outputs/bundle/release/app-release.aab`.
   Önce APK'yı telefonda açıp dene (yeni imza: eski uygulamayı silmek gerekir, ilerleme gider)
4. Play Console: uygulama oluştur, formlar (`docs/release-android.md` §5: reklam içeriyor, veri güvenliği,
   hedef kitle 13+, gizlilik URL'si GitHub Pages), AAB'yi kapalı teste yükle, arkadaşları test kullanıcısı ekle
5. Sonra: 1.9.0 Türkçe/İngilizce dil desteği (ayarlarda seçim, ilk açılışta telefon dili; ~300 metin,
   `Strings` yapısı dile göre olacak şekilde yeniden kurulacak; önce planı anlat). Sonra C3b (Play Billing)

## Denenen ve işe yaramayanlar
- perl `s|...|...|` deseninde `\|` alternation olur, eşleşme dosyanın başına yazar → `s{}{}` ya da Edit aracı;
  Türkçe karakter ve `{}` içeren uzun değişikliklerde doğrudan Edit/Write kullan
- Sandbox'tan adb → "unauthorized"; adb'yi kullanıcının terminal sekmesinde çalıştır
- `run_in_terminal`: `$env:`, `if`, pipe kabul etmez; tam yolları açık yaz
- Widget testlerinde art arda iki `tap` arasında `pump()` yoksa ikinci dokunuş eski değeri kullanır;
  rota açılınca önce `pump()` sonra `pump(süre)`
- Testte gerçek `generateLevel` + `Isolate.run` sahte saatte bitmez → testte üreticiyi override et
- Ekran görüntüsü aracında `Text`'ler `Material` dışında sarı alt çizgi alır → `Material(transparency)` sar

## Açık sorular
- Arka plan müziği, başarımlar (dil desteğinden sonra)
- Mağaza açılınca: gerçek AdMob kimlikleri + test cihazları, başlangıç tozu 150 kalacak mı
