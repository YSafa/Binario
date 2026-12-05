# Firebase kurulumu (günlük bulmaca ve liderlik tablosu)

Bu adımları sen yaparsın; Claude'un kabuğunda ağ yok. 1-6 şimdi yapılabilir. 7. bölümü
(`flutterfire configure`) kod tarafında "Adım 6"ya gelince birlikte yapacağız, çünkü Android
dosyalarını değiştiriyor. Konsollardaki menü adları zamanla değişebilir; bulamazsan sor.

## 1. Firebase projesi
1. https://console.firebase.google.com → **Proje ekle** → ad: `Celestial Grid`.
2. Google Analytics: projede açık kalabilir. Uygulamaya Analytics paketi eklenmediği sürece veri
   toplanmaz; eklenirse gizlilik politikası ve veri güvenliği formu da değişir.
3. Proje ayarları → **Android uygulaması ekle** → paket adı `com.ysafa.binario`, takma ad
   `Celestial Grid`. `google-services.json` indirmeyi şimdilik atla (7. bölümde otomatik gelir).
4. **SHA parmak izleri:** Proje ayarları (sol üstte dişli) → **Genel** → aşağıda "Uygulamalarınız"
   → Android uygulaması → **Parmak izi ekle**. Her biri ayrı eklenir, SHA-1 ve SHA-256 ikisi de:
   - **Play uygulama imzalama anahtarı** ve **yükleme anahtarı:** Play Console → Celestial Grid →
     **Google Play ile korunanlar** → "Google Play Store koruması" satırını aç → **Uygulama
     imzalama**. Şifre gerekmez; düğmeye basınca parmak izi panoya kopyalanır. Eklenecekler:
     - "Uygulama imzalama anahtarı" → **Klasik anahtar** sütunu (kuantum sonrası sütunu gerekmez)
     - "Önceki uygulama imzalama anahtarları" listesindeki her anahtar (satırdaki ⋮ menüsü)
     - "Anahtarı yükleyin" kutusu (yükleme anahtarı; `dist/` APK'ları bununla imzalı)
   - "Anahtarı değiştir" ve "Sıfırlama talep edin" düğmelerine basma.
   - **Debug anahtarı** (telefonda `flutter run` için; varsayılan şifre `android` herkese açıktır):

     ```powershell
     keytool -list -v -keystore "$env:USERPROFILE\.android\debug.keystore" -alias androiddebugkey -storepass android
     ```
   Parmak izleri gizli değildir ama repoya yazılmaz (bkz. "GitHub'da görünmeyecekler").

## 2. Plan: Spark (ücretsiz)
Proje **Spark** planında kalır: kart yok, fatura yok; günlük kota dolarsa o gün durur. Cloud
Functions kullanılmaz; kuralları Firestore güvenlik kuralları uygular (`firestore.rules`).
Blaze'e geçmeyi Claude önermedikçe **Upgrade**'e basma.

## 3. Firestore
1. **Databases & Storage → Firestore** → **Create database**.
2. Edition: **Standard**. Database ID: `(default)` (değiştirme).
3. Location: `europe-west1` (Belçika). Sonradan değişmez.
4. Rules: **production mode** (her şey kapalı başlar; "test mode" 30 gün herkese açık bırakır).

## 4. Authentication
1. **Security → Authentication** → Başlayın → Oturum açma yöntemi → **Anonim**: etkinleştir.
2. **Play Games** sağlayıcısı 5. bölümden sonra açılacak (istemci kimliği ve gizli anahtar ister).

## 5. Play Games Services (profili Google Play'e bağlamak için)
1. Play Console → Celestial Grid → **Büyüme → Play Games Services → Kurulum ve yönetim → Yapılandırma**.
2. "Hayır, oyunum Google API'lerini kullanmıyor" değil: **mevcut Google Cloud projesini kullan**
   seçip Firebase projesini (`Celestial Grid`) seç.
3. **Kimlik bilgisi ekle → Android**: paket `com.ysafa.binario`, OAuth istemcisini Google Cloud'da
   oluştur (ekrandaki bağlantı), SHA-1 = Play uygulama imzalama anahtarı. Debug için ikinci bir
   Android kimlik bilgisi: debug SHA-1.
4. **Kimlik bilgisi ekle → Oyun sunucusu**: "Web uygulaması" türünde OAuth istemcisi. Bu
   istemcinin **istemci kimliği** ve **gizli anahtarını** kopyala.
5. Firebase → Authentication → Oturum açma yöntemi → **Play Games** → etkinleştir, 4'teki
   kimliği ve gizli anahtarı yapıştır.
6. Play Games Services → **Test kullanıcıları**: kendi hesabın ve kapalı test hesapları.
   Yayınlamayı (Publish) şimdilik yapma; test kullanıcıları yayınlamadan da giriş yapabilir.

Gizli anahtarı sohbete yazma; sadece Firebase konsoluna gir.

## 6. App Check (skoru sadece gerçek uygulama gönderebilsin)
1. Firebase → **App Check** → Android uygulaması → **Play Integrity** → kaydet.
2. Play Console → Uygulama bütünlüğü → **Play Integrity API** → Google Cloud projesini bağla
   (Firebase projesi).
3. "Zorunlu kıl" (Enforce) düğmesine **henüz basma**; uygulama hazır olunca birlikte açacağız.

## 7. Bilgisayar araçları
Node LTS kurulu (`winget install OpenJS.NodeJS.LTS`). PowerShell .ps1 çalıştırmadığı için komutlar `npm.cmd` / `npx.cmd` diye yazılır. Firebase CLI `server/` klasörünün paketlerinde (`npm.cmd install` ile gelir), o yüzden `server/` içinde `npx.cmd firebase ...` diye çalışır. Giriş:

```powershell
npx.cmd firebase login
```

```powershell
& C:\src\flutter\bin\dart.bat pub global activate flutterfire_cli
```

`flutterfire configure` komutunu Claude söyleyince proje klasöründe çalıştıracaksın.

**Bulmaca yükleme anahtarı:** Firebase → Settings → Proje ayarları → **Hizmet hesapları** →
**Yeni özel anahtar oluştur**. İnen JSON dosyasını `%USERPROFILE%\binario-firebase-admin.json`
olarak kaydet (proje klasörüne koyma). Bu dosya veritabanına tam yetki verir: kimseyle paylaşma,
sohbete yapıştırma. Claude sadece yolunu kullanır.

## 8. Kurallar ve günlük bulmacalar (`server/` klasörü)
Komutlar `server/` klasöründe çalışır. İlk sefer:

```powershell
cd C:\Projects\Binario\server
```

```powershell
npm.cmd install
```

```powershell
npx.cmd firebase use --add
```
(`npx.cmd firebase use --add` projeyi seçtirir ve kimliği `server/.firebaserc`'ye yazar; o dosya git dışında.)

**Kural testleri** (Firestore emülatörü; Java gerekir, `java -version` ile bak):
```powershell
npm.cmd test
```

**Kuralları ve sıralama dizinini yükle:**
```powershell
npm.cmd run deploy
```

**Bir yıllık bulmacayı üret ve yükle** (proje klasöründe üret, `server/`'da yükle):
```powershell
& C:\src\flutter\bin\dart.bat run tool/make_daily.dart
```

```powershell
node upload_daily.mjs ..\build\daily\daily-YYYY-AA-GG-365.json
```
Yüklenmiş günlere dokunulmaz. Ne kadar gün kaldığını görmek için `npm.cmd run check`; 30 günden az
kalınca uyarır. Üretilen dosyada çözümler var: yükledikten sonra silebilirsin, kimseyle paylaşma.

## GitHub'da görünmeyecekler
`lib/firebase_options.dart`, `android/app/google-services.json`, kökteki `firebase.json` ve her
`.firebaserc` `.gitignore`'da (`server/firebase.json` kimlik içermez, repoda kalır). Proje kimliği, uygulama kimlikleri ve API anahtarları sadece bu bilgisayarda kalır;
yeni bilgisayarda `flutterfire configure` ile yeniden üretilir. Kodda ve belgelerde proje kimliği
yazılmaz.

## Bitince Claude'a söyle
- Hangi bölümler tamam, nerede takıldın
