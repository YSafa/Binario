# Android yayın rehberi

Kod tarafı hazır: imzalama yapılandırması `android/app/build.gradle.kts` içinde,
gizlilik politikası `docs/privacy-policy.md`, mağaza metni `store/listing-tr.md`,
512 px ikon `store/icon-512.png`. Aşağıdaki adımlar senin hesabınla yapılmalı.

## 1. Yükleme anahtarı (upload key) oluştur — bir kez

Anahtarı repo DIŞINDA bir yerde tut ve yedekle; kaybedersen güncelleme
yükleyemezsin (Play App Signing açıksa Google'dan sıfırlama istenebilir).

```powershell
keytool -genkey -v -keystore $env:USERPROFILE\binario-upload.jks -keyalg RSA -keysize 2048 -validity 10000 -alias upload
```

`keytool`, Android Studio'nun JDK'sıyla gelir:
`C:\Program Files\Android\Android Studio\jbr\bin\keytool.exe`

## 2. `android/key.properties` dosyasını oluştur

Bu dosya `.gitignore`'da; asla commit'leme.

```properties
storePassword=<şifren>
keyPassword=<şifren>
keyAlias=upload
storeFile=C:/Users/<kullanıcı>/binario-upload.jks
```

Dosya yoksa release derlemesi debug anahtarıyla imzalanır (Play kabul etmez).

## 3. App bundle derle

```powershell
flutter build appbundle --release
```

Çıktı: `build/app/outputs/bundle/release/app-release.aab`

Her yeni yüklemede `pubspec.yaml` içindeki `version: 1.0.0+1` satırının `+`
sonrasını (versionCode) artır.

## 4. Gizlilik politikasını yayınla

Play bir URL ister. En kolayı: GitHub reposunda Pages'i aç
(Settings → Pages → `main` / `docs`) ve
`https://ysafa.github.io/celestial-grid/privacy-policy` adresini kullan. Hesap silme
(Uygulama içeriği → Veri güvenliği → "Hesap silme URL'si"):
`https://ysafa.github.io/celestial-grid/delete-account`. E-postayla gelen silme
talepleri `server/delete_account.mjs` ile silinir.

## 5. Play Console

1. Geliştirici hesabı aç (tek seferlik ücret) ve uygulamayı oluştur:
   ad "Celestial Grid", varsayılan dil Türkçe, Oyun, Ücretsiz.
2. Uygulama içeriği: gizlilik politikası URL'si, **"Reklam içeriyor: Evet"**,
   içerik derecelendirme anketi, hedef kitle (13+ önerilir; 13 altı seçilirse
   Aileler politikası ve ek reklam ayarları gerekir), veri güvenliği formu:
   AdMob nedeniyle "Cihaz veya diğer kimlikler" (reklam kimliği), "Yaklaşık
   konum" ve "Uygulama etkileşimleri" toplanır, üçüncü tarafla (Google)
   paylaşılır, amaç "Reklam veya pazarlama"; veriler aktarımda şifrelenir.
3. AdMob: hesap aç, uygulamayı ekle (Play'deki uygulamaya bağla), iki reklam
   birimi oluştur: "Ödüllü" ve "Geçiş". Uygulama kimliğini
   `android/app/src/main/AndroidManifest.xml`'e, birim kimliklerini
   `lib/ads/admob_service.dart` (`AdIds`) içine yaz (şu an Google'ın test
   kimlikleri var). AdMob → Gizlilik ve mesajlaşma: AEA/BK için GDPR izin
   mesajını oluştur ve yayınla (oyundaki izin penceresi bunu gösterir).
   Gerçek kimliklerle kendi reklamına tıklama; denerken test cihazı ekle.
4. Mağaza girişi: `store/listing-tr.md` metinleri, ikon, öne çıkan görsel,
   ekran görüntüleri.
5. Test → Dahili test (veya Kapalı test): yeni sürüm oluştur, `.aab` dosyasını
   yükle, test kullanıcılarını ekle, yayınla.

Not: Yeni kişisel hesaplarda üretime çıkmadan önce bir süre kapalı test
(belirli sayıda test kullanıcısıyla) zorunlu olabilir; Play Console'daki
güncel koşulları kontrol et.
