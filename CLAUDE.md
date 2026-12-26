# Binario (oyun adı: Celestial Grid)

## Ne yapıyor
LinkedIn Tango kurallarıyla (yıldız/ay, =/×) oynanan, sonsuz bölümlü, her bulmacası tahminsiz
mantıkla çözülebilen, açıklamalı ipucu veren mobil öncelikli bulmaca oyunu; 2.0'da günlük bulmaca +
liderlik tablosu + seri. Bilerek yok: zorluk seçimi, farklı tahta boyutları.

## Teknoloji ve çalıştırma
- Flutter 3.50 / Dart 3.14 (`C:\src\flutter`), Android + Windows. Material: `package:material_ui/material_ui.dart`
- Riverpod, `shared_preferences`, `audioplayers`, `google_mobile_ads`, Firebase (Auth, Firestore, App Check),
  `games_services`; test: unit + widget; `server/` Node (kurallar, yükleme, emülatör testi)
- `flutter run -d windows --dart-entrypoint-args=--phone` (telefon boyutu) · `flutter test` · `flutter analyze`

## Klasör yapısı
- `lib/core/` saf Dart motor · `lib/game/` durum (Riverpod) · `lib/ui/` ekranlar · `lib/storage/` kayıt · `lib/ads/`
- `tool/` araçlar · `docs/` gizlilik + yayın rehberi · `store/` mağaza metni/görselleri · `server/` Firestore

## Kurallar
- Kodu tamamen Claude yazar. Kod/yorum İngilizce, her sınıf ve önemli fonksiyona doc yorumu; kullanıcıya Türkçe.
- `core/` saf Dart, Flutter'a bağımlı olamaz; her core adımı testle biter.
- Her adım sonunda uygulamada neyi nasıl deneyeceğini söyle; değişiklikten sonra `--phone` pencereyi aç.
- Büyük adımda önce planı anlat, onay al. Sadece istenen yere dokun. Hata düzeltme ile refactor'u karıştırma.

## Kalıcı kararlar
- Bölüm no → seed (kendi PRNG'miz `core/seeded_random.dart`); generator tahmin gerektiren bulmacayı reddeder.
  Solver/generator/levels değişirse bölümler değişir, yarım kayıt atılır. Paket `com.ysafa.binario`
- Zorluk (`core/levels.dart`, ölçüm `dart run tool/measure_curve.dart`): asgari verili 11/9/8, satır analizi
  51'den (%10→%50), meydan okuma 3 adaydan en zoru (25/35/45, sonra 5→4→3'te bir). Oyun "chill" kalmalı
- Metinler `lib/l10n/app_<dil>.arb` (kaynak `app_tr.arb`, `flutter gen-l10n`, üretilenler commit'lenir); ekranda
  `context.s.x`, birleşik `ui/l10n.dart`, ipucu `ui/hint_text.dart`; core metin üretmez. 84 dil: yeni metin önce
  TR+EN, sonra toplu çeviri (emoji yok). Noto/telefon fontu `AppTheme.notoLanguages`/`phoneFontLanguages`; RTL
  (ar, fa, he, ps, ur) aynalanır, tahta değil. `font_coverage_test` her çevirinin harflerini fontta arar
- Kayıt `GameStorage` (testte `MemoryStorage`): `progress.v1`, `savedGame.v1`, `settings.v1`, `levelRecords.v1`,
  `wallet.v1`, `cosmetics.v1`, `ads.v1`, `daily.v1`, `purchases.v1`. Yeni anahtar `allowList`'e de eklenmeli
- REKOR: aynı bölümün önceki çözümünü geçince. Çözülmüş bölüm = `< currentLevel`. Hamle: aynı hücreye ardışık
  dokunuş tek hamle. Hata 1 sn gecikmeli. Süre `elapsedBefore` + `runningSince`, Timer yok. Ekonomi
  `game/economy.dart`, başlangıç 150 toz, ödül sadece ilk çözümde
- Yardımcılar (adı "Yardımcılar", güçlendirme değil; `Helper`): İpucu, Geri al, Hatasız. Bölüm başı ücretsiz
  haklar, cüzdanda hak (`hint/undo/rewindTokens`), önce hak sonra toz; mağazada 5/1/5. Hatasız hep ücretli,
  aynı tahtada ikinci basış ücretsiz reddedilir (`checkedBoard`). Kural metni sayılardan (`s.helperRules`)
- Günlük (`core/daily*.dart`, `game/daily_*.dart`): gün 00:00 UTC, zorluk %20/55/25, tek deneme, sadece 1 ipucu
  + 10 geri al (Hatasız yok), süre çıkınca durur (telefon ölçer; sunucu "başlangıçtan beri geçenden uzun değil"
  der). Sıra: süre→hamle→yardımcı→önce gönderen. Ödül 20, hafta +25, ilk 3 75/50/25 (ertesi gün). Dondurma: başta
  1, en fazla 2, 14 çözümde +1, 150 toz. Profil adı 3-16 harf/rakam, Google Play'e bağlanır. Bölüm istatistiğini
  etkilemez. Simge telefon saatiyle 06-18 güneş, diğer saatler ay. Bildirim (`core/daily_reminder.dart`): çözümden 24 sa
  sonra, 22-09 arası 09:00'a kayar; ilk günlükten sonra sorulur, Ayarlar'dan kapanır. Bir telefonda bir gün bir kez
  (`DailyData.playedDay/lockedDay`: profil değişirse o gün kilitli). Sıralama ilk 100 (kazanma ekranı 5)
- Bölüm sıralaması `game/level_board.dart`: Firestore `levelBoard/{uid}` (ad, en yüksek çözülen bölüm, reachedAt), ilk 25,
  sadece profil adı olanlar; sınır yok (saçma satır elle silinir). Servis kendisi giriş yapmaz (çift anonim hesap olur)
- Sunucu: Firebase Spark (Functions yok); kontroller `server/firestore.rules` (değişince `npm.cmd test` +
  `npm.cmd run deploy`). Bulmacalar önceden yüklenir (`tool/make_daily.dart` gizli seed → `server/upload_daily.mjs`,
  30 gün kala uyarır). Windows'ta `FakeDailyService`. Kimlik dosyaları git dışında (`docs/firebase-setup.md`)
- Öğretici: her derste bir yardımcı (2 İpucu, 3 Geri al, 4 Hatasız), sonda yardımcı kuralları penceresi
- Mağaza: katalog `game/cosmetics.dart` (id'ler kalıcı). 11 tema (sadece arka plan), 32 yıldız + 32 ay şekli
  (`ui/widgets/glyphs.dart`, sıra = şekil no, adlar Türkçe), 37 renk (`color.<hex>`) yıldıza VEYA aya, ikisi
  aynı renk olamaz. Envanter ana menüde ayrı (`ShopScreen(inventory: true)`)
- Reklam: kurallar `game/ads.dart` (ilk 10 bölüm yok, 3 çözümde bir geçiş reklamı sadece kazanma ekranından
  çıkarken, toz reklamı +10 günde 5). `AdMobService` (UMP izin), Windows/test `NoAdService`/`FakeAdService`.
  Reklam sadece gösterilecekken istenir (`prepareInterstitial`, ödüllü dokununca). Gerçek kimlikler sadece release'te
  (`AdIds` kReleaseMode, uygulama kimliği build.gradle manifestPlaceholders), debug'da TEST; telefonu `AdIds.testDevices`'a
  ekle. Reklamsız (`AdState.adFree`): geçiş reklamı yok, toz reklamı kalır
- Satın alma `game/purchases.dart` (Play: `play_purchase_service.dart`, Windows/test `FakePurchaseService`): ürün
  id'leri kalıcı (dust_500/1500/4000/10000, remove_ads). Önce teslim, sonra tüket (`autoConsume: false`); doğrulama
  sadece cihazda (Spark). Fiyatlar Play Console'da (dünya $, Türkiye TL ayrı)
- Bulut kaydı `game/cloud_save.dart`: sadece Google Play'e bağlı profil, `profiles/{uid}.save` (ayarlar ve yarım
  bölüm hariç). Bağlanınca farklı kayıt → oyuncu seçer; seçmeden asla yüklenmez; reklamsızlık hiç kaybolmaz.
  Ayarlar → Bağlı → bağlantıyı kes (Firebase çıkışı + `CloudSync.forget`)
- Kodlar: 8 karakter (`RedeemCodes.alphabet`, 0/O/1/I yok), hesap başına bir kez, `maxUses`/`expiresAt`
  kurallarda. Üretim `server/make_codes.mjs` (kodlar `server/codes/`, git dışı). Mağaza → Kod kullan. Kaybolan hesap: yedeksiz,
  elle `--level N` kodu (N'e kadar çözülmüş sayılır, sadece ilerletir, istatistik uydurmaz; 2.1.1+)
- Release R8 ile küçültülür: reflection sınıfları `android/app/proguard-rules.pro`'da korunur (WorkManager
  silinince 1.7.0-1.7.1 açılmadan kapanıyordu). Android'e dokunan her değişiklikten sonra APK telefonda denenir
- Performans: sonsuz animasyon yok (`performance_test`), semboller resim önbelleğinde, hücre `RepaintBoundary`,
  `small_screen_test`. Geçiş: `openLevel` → `LoadingScreen` (`Isolate.run`); bütün sayfalar `fadeRoute`. Titreşim
  sadece hata/kazanmada (`ui/haptics.dart`), ses müziği durdurmaz (`mixWithOthers`)
- Görsel: renkler `ui/theme/app_colors.dart`, fontlar Outfit + Space Mono. Ekran görüntüleri `flutter test
  tool/screenshots_test.dart` (1080x2160; TR `docs/screenshots/`, EN `docs/screenshots/en/`), öne çıkan görsel
  `tool/feature_graphic_test.dart`. Play mağaza girişi varsayılan en-US + tr-TR (metin `store/listing-*.md`)
- Sürüm: paylaşılan her APK/AAB öncesi artır (düzeltme patch, özellik minor, `+build` her derlemede +1);
  `pubspec.yaml` + `lib/version.dart` + `CHANGELOG.md` birlikte (test kontrol eder), arada "Unreleased". Etiket `v<sürüm>`
- GitHub deposu `YSafa/celestial-grid` (eski adı Binario). Play Console/AdMob'daki gizlilik ve hesap silme adresleri
  `ysafa.github.io/celestial-grid/...` (`docs/`'tan gelir). Eski `ysafa.github.io/Binario/...` de açık kalır:
  `docs/`'taki bu iki sayfa değişince `YSafa/YSafa.github.io` deposunun `Binario/` klasörüne de kopyala. "Binario" adlı yeni depo açma (yönlendirme bozulur)

## Ortam notları
- PowerShell'de .ps1 çalışmaz (`npm.cmd`, `npx.cmd`). Terminalde `& C:\src\flutter\bin\flutter.bat`
- Claude'un kabuğu sandbox'lı: ağ yok, `pub add` ve `flutter build` kullanıcının terminal sekmesinde. adb de
  orada (sandbox'taki adb "unauthorized" görür): `C:\Users\safat\AppData\Local\Android\Sdk\platform-tools\adb.exe`
- Telefon Galaxy A35 (`R6CX601589F`), APK/AAB `dist/` (git dışı). Windows kaydı `%APPDATA%\com.ysafa\Celestial
  Grid\shared_preferences.json`. Yükleme anahtarı `%USERPROFILE%\binario-upload.jks` + `android/key.properties`

## Oturum kuralları
- Oturum başında HANDOFF.md'yi oku. "Bitirelim" denince HANDOFF.md'yi güncelle.
- Yeni istek öncekinden bağımsızsa /clear öner.
