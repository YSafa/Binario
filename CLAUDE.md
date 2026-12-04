# Binario (oyun adı: Celestial Grid)

## Ne yapıyor
LinkedIn Tango kurallarıyla (yıldız/ay, =/×) oynanan, sonsuz bölümlü, her bulmacası
tahminsiz mantıkla çözülebilen ve adım adım açıklamalı ipucu veren mobil öncelikli
bulmaca oyunu. Eski Java sürümü (referans): https://github.com/YSafa/Java-Binario-clone

## İlk sürüm kapsamı
- Var: sonsuz bölüm (bölüm no → seed, deterministik), sakin artan zorluk + "Meydan okuma" bölümleri,
  açıklamalı ipucu (önce hatayı gösterir), canlı kural ihlali, geri al, süre, kazanma ekranı,
  yerel kayıt (bölüm, yarım oyun, istatistik, ayarlar), Figma görünümü (koyu/açık tema),
  hamle sayacı, baştan başla, sağ tık ters döngü, ses efektleri, öğretici
- Yok (bilerek): zorluk seçimi, hesap/sunucu, liderlik tablosu, farklı tahta boyutları,
  günlük bulmaca. Para kazanma (reklam + oyun parası satışı) C aşamasında planlanıyor

## Teknoloji
- Flutter 3.50 / Dart 3.14 (SDK: `C:\src\flutter`), hedef: Android + Windows
- Riverpod (`flutter_riverpod`), kayıt: `shared_preferences`, test: Dart unit + widget test
- Not: Flutter 3.50'de Material `package:material_ui/material_ui.dart` paketinden gelir

## Çalıştırma
- Windows: `flutter run -d windows` (telefon boyutunda pencere: `--dart-entrypoint-args=--phone`)
- Android: `flutter run -d <cihaz>` (`flutter devices`)
- Test: `flutter test` — Analiz: `flutter analyze`

## Klasör yapısı (lib/)
- `core/`: saf Dart oyun motoru (model, rules, logic_solver, generator, difficulty, levels)
- `game/`: oyun durumu (hamleler, geri al, süre, ipucu), core'u kullanır
- `ui/`: ana menü, oyun ekranı, ipucu paneli, kazanma ekranı
- `storage/`: bölüm ilerlemesi, yarım oyun, istatistik
- `tool/`: üretim süresi ölçümü, ikon çizici (`dart run tool/make_icon.dart`)
- `docs/`: gizlilik politikası, Android yayın rehberi; `store/`: mağaza metni + 512 ikon
- `design/figma-make/`: Figma Make tasarımı (React), görsel referans; `ui/theme/` renkleri buradan

## Kurallar
- Kodu tamamen Claude yazar. Kod ve yorumlar İngilizce (CV/GitHub için); her sınıf ve
  önemli fonksiyon için açıklayıcı doc yorumu. Kullanıcıya açıklamalar Türkçe.
- `core/` saf Dart; Flutter'a bağımlı olamaz. Her core adımı testlerle biter.
- Her adımın sonunda uygulamada neyi nasıl deneyeceğini kullanıcıya söyle.
- Büyük adımlarda önce planı anlat, onay almadan kod yazma.
- Sadece istenen yere dokun; ilgisiz kodu "iyileştirme".
- Hata düzeltme ile refactor'u aynı adımda karıştırma.

## Kalıcı kararlar
- Riverpod durum yönetimi — plan kararı
- Bölüm no → seed (deterministik); generator tahmin gerektiren bulmacayı reddeder
- org `com.ysafa`, paket adı `binario` (Android: `com.ysafa.binario`)
- Kendi PRNG'miz (`core/seeded_random.dart`, mulberry32): `dart:math` Random sürümler arası
  sabit değil. Solver/generator/levels değişirse bölümler değişir → yarım kayıtlar atılır.
- Core metin üretmez; oyuncu metinleri Türkçe, hepsi `ui/strings.dart` + `ui/hint_text.dart`
- Kayıt: `GameStorage` arayüzü (testte `MemoryStorage`), anahtarlar `progress.v1`, `savedGame.v1`,
  `settings.v1`, `levelRecords.v1` (bölüm → en iyi süre/en az hamle/ipucusuz)
- REKOR etiketi bölüm rekoruna göre: sadece aynı bölümün önceki çözümünü geçince (ilk çözüm rekor değil).
  Çözülmüş bölüm = `< currentLevel`. "Hatasız": geçmişte tüm dolu hücreleri doğru son tahtaya döner
- Ekonomi (C1): tüm sayılar `game/economy.dart`; cüzdan `wallet.v1` (başlangıç 150 toz). Ödül sadece
  ilk çözümde. "Hatasız" geri alınacak hamle varken hep aktif ve hep ücretli (doğruluğu bedava ele vermesin).
  Aynı tahtada ikinci kez basılırsa ücretsiz reddedilir (`GameState.checkedBoard`, `PaidResult.alreadyChecked`)
- Yardımcılar (İpucu, Geri al, Hatasız; `Helper` enum, `game/economy.dart`): oyunda adı "Yardımcılar"
  ("güçlendirme" değil). Hak cüzdanda (`hintTokens`/`undoTokens`/`rewindTokens`), önce hak sonra toz.
  Mağazada tek kullanım fiyatına satılır, `[−][X][+][Tümü]` + alttaki butonla onaylı satın alma
  (`ui/widgets/helper_shop.dart`). Kurallar metni koddaki sayılardan (`Strings.helperRules`)
- Öğretici: her derste bir yardımcı (2 İpucu, 3 Geri al, 4 Hatasız; `TutorialStep.helper/wrong`),
  bitince veya atlanınca yardımcı kuralları penceresi
- Mağaza (C2): katalog `game/cosmetics.dart` (id'ler kalıcı, değiştirme), envanter `cosmetics.v1`.
  Tema sadece arka plan (`ui/theme/cosmetic_themes.dart`). 32 yıldız + 32 ay şekli Figma
  `design/figma-make/appearance.tsx`'ten `ui/widgets/glyphs.dart`'a çevrildi (sıra = şekil no).
  Renkler ayrı eşya (`color.<hex>`), yıldıza VEYA aya takılır, ikisi aynı renk olamaz
  (`colorTakenByOther`); varsayılan sarı/mor. Şekil adları Türkçe (`Strings.shapeNames`, id İngilizce).
  Envanter ana menüde ayrı (`ShopScreen(inventory: true)`). Metinler hep "yıldız/ay" der
- Reklamlar (C3a): kurallar `game/ads.dart` (`AdRules`: ilk 10 bölüm reklamsız, 3 çözümde bir
  geçiş reklamı sadece kazanma ekranından çıkarken, toz reklamı +10 günde 5), kayıt `ads.v1`.
  Gösterim `ads/ad_service.dart` arayüzü: Android `AdMobService` (UMP izin formu), Windows/test
  `NoAdService`, testte `FakeAdService` (`test/helpers.dart`). Şu an Google TEST kimlikleri
  (`AdIds` + manifest); gerçek kimlikler ancak oyun mağazaya çıktıktan sonra yazılır. Önce
  geliştirici ve test eden telefonlar AdMob'a test cihazı olarak eklenir (kendi reklamına
  bakmak/tıklamak hesabı kapattırır)
  Release derlemesi R8 ile küçültülür: reflection ile açılan sınıflar `android/app/proguard-rules.pro`'da
  korunur (WorkManager'ın WorkDatabase_Impl'ı silinince 1.7.0-1.7.1 açılmadan kapanıyordu).
  Android'e dokunan her değişiklikten sonra release APK telefonda açılarak denenir
- Performans: sonsuz animasyon yok (kısa efekt olur; `test/ui/performance_test.dart` ekranların
  durulduğunu kontrol eder). Semboller parıltısıyla birlikte resim olarak önbellekte
  (`_SymbolPainter._cache`), her hücre ayrı `RepaintBoundary`. Küçük ekran testi:
  `test/ui/small_screen_test.dart` (320x568, 360x640, yazı x1.3)
- Bölüm açılışı: `openLevel` → `LoadingScreen` (üretim `Isolate.run`, en az 400 ms). Sayfa geçişi
  `ui/transitions.dart`: sayfaların arka planı yok, önce eski sayfa söner sonra yeni belirir; bütün
  sayfalar `MaterialPageRoute` (`fadeRoute`) olmalı, yoksa alttaki sayfa sönmez
- Zorluk eğrisi (`core/levels.dart`, ölçüm `dart run tool/measure_curve.dart`): 1-10 çok verili +
  işaretler korunur, asgari verili 11 (11-15) / 9 (16-50) / 8 (51+), satır analizi 51'den sonra
  (%10→%50), meydan okuma 3 adaydan en zoru; 25/35/45 sonra 100'e kadar 5'te, 200'e kadar 4'te,
  sonra 3'te bir. Oyun "chill" kalmalı
- Hamle: aynı hücreye ardışık dokunuşlar tek hamle; geri al hamleyi azaltır; baştan → 0
- Hata gösterimi 1 sn gecikmeli (`GameScreen._shownErrors`); öğretici `tutorialDone` bitene kadar oyundan önce
- Ekran görüntüleri: `flutter test tool/screenshots_test.dart` → `docs/screenshots/` (README + mağaza,
  1080x2160: Play en fazla 2:1 kabul eder). Öne çıkan görsel: `flutter test tool/feature_graphic_test.dart`
  → `store/feature-graphic.png`
- Süre: controller'da Timer yok; `elapsedBefore` + `runningSince`, sayaç widget'ta
- Görünüm: Figma renkleri `ui/theme/app_colors.dart` (ThemeExtension, `context.colors`);
  fontlar Outfit (variable, `AppTheme.text` ile wght) + Space Mono, `assets/fonts`
- Titreşim: sadece gösterilen hata ve kazanmada (`ui/haptics.dart`, `Buzz`), ayarlarda kapatılır
  (`settings.vibration`); testte `NoHaptics`
- Ses: `audioplayers`, WAV dosyaları `tool/make_sounds.dart` ile üretilir; testte `SilentSound`.
  Efektler ses odağı almaz (`mixWithOthers`), başka uygulamanın müziğini durdurmaz
- Büyük harf: Türkçe etiketlerde `Strings.upper` (i→İ), İngilizce başlıkta normal
- Sürüm: paylaşılan her APK/AAB öncesi artır (düzeltme → patch, özellik → minor, `+build` her
  derlemede +1); `pubspec.yaml` + `lib/version.dart` + `CHANGELOG.md` birlikte (test kontrol eder).
  Arada yapılan değişiklikler CHANGELOG "Unreleased" altına yazılır. Etiket: `v<sürüm>`

## Ortam notları
- PowerShell'de script çalıştırma kapalı (ExecutionPolicy); .ps1 yerine komutları doğrudan çalıştır
- Kullanıcının terminal sekmelerinde `flutter` PATH'te olmayabilir; `& C:\src\flutter\bin\flutter.bat` kullan
- Windows kaydı: `%APPDATA%\com.ysafa\Celestial Grid\shared_preferences.json` (eski "Binario" klasörü kullanılmıyor)
- Telefon: Galaxy A35 (`R6CX601589F`), adb: `%LOCALAPPDATA%\Android\Sdk\platform-tools\adb.exe`
- Paylaşılan APK'lar `dist/` (gitignore'da); `flutter build apk --release` sonrası oraya kopyala
- Android SDK: `%LOCALAPPDATA%\Android\Sdk`; paketler yeni CLI ile:
  `...\Sdk\cmdline-tools\latest\bin\android.exe sdk install ndk/28.2.13676358` (NDK kurulu)
- Sandbox'ta ağ yok: SDK/paket indirme ve `flutter build` kullanıcının terminalinde
- Claude'un kabuğu sandbox'lı: oradan yapılan `flutter pub get/add` pub cache'i kullanıcıya görünmez.
  Paket ekledikten sonra `flutter pub get` ve `flutter run`'ı kullanıcının terminal sekmesinde çalıştır.

## Oturum kuralları
- Oturum başında HANDOFF.md'yi oku.
- "Bitirelim" denince HANDOFF.md'yi güncelle.
- Yeni istek öncekinden bağımsızsa /clear öner.
