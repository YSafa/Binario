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
- `lib/core/` saf Dart motor (model, rules, logic_solver, generator, difficulty, levels) · `lib/game/` durum
  (Riverpod) · `lib/ui/` ekranlar · `lib/storage/` kayıt · `lib/ads/` reklam servisi
- `tool/` ölçüm/ikon/ses/ekran görüntüsü araçları · `docs/` gizlilik + yayın rehberi · `store/` mağaza
  metni, ikon, öne çıkan görsel · `design/figma-make/` Figma tasarımı · `server/` Firestore kuralları + yükleme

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
- Metinler `lib/l10n/app_<dil>.arb` (kaynak `app_tr.arb`, `flutter gen-l10n` üretir, üretilenler commit'lenir);
  ekranda `context.s.x`, birleşik metinler `ui/l10n.dart` (`AppStrings`), ipucu `ui/hint_text.dart`; core metin
  üretmez. Büyük harf `s.upper`. Yeni dil: arb dosyası + `languageNames` (adı kendi dilinde, alfabetik).
  Telefon dili desteklenmiyorsa İngilizce; ayarda `language` (null = telefon dili). 84 dil; Outfit'te harfi
  olmayan diller (Kiril, Yunan, Vietnam...) `AppTheme.notoLanguages`: arayüz tümüyle Noto Sans. Asya/Hint/Arap/İbrani
  dilleri `AppTheme.phoneFontLanguages`: harfler telefonun yazı tipinden. Çince `zh` + `zh_Hant`. Sağdan sola diller (ar, fa, he, ps, ur) arayüzü aynalar, tahta soldan sağa kalır;
  sol/sağ yerine `EdgeInsetsDirectional`/`PositionedDirectional`. Çevrilmemiş dil `upcomingLanguageNames`'te "Yakında".
  `font_coverage_test` her çevirinin harflerini yazı tipinde arar
- Kayıt `GameStorage` (testte `MemoryStorage`): `progress.v1`, `savedGame.v1`, `settings.v1`, `levelRecords.v1`,
  `wallet.v1`, `cosmetics.v1`, `ads.v1`, `daily.v1`. Yeni anahtar SharedPreferences `allowList`'e de eklenmeli
- REKOR: aynı bölümün önceki çözümünü geçince. Çözülmüş bölüm = `< currentLevel`. Hamle: aynı hücreye ardışık
  dokunuş tek hamle. Hata 1 sn gecikmeli gösterilir. Süre: `elapsedBefore` + `runningSince`, Timer yok
- Ekonomi: sayılar `game/economy.dart`, başlangıç 150 toz, ödül sadece ilk çözümde
- Yardımcılar (adı "Yardımcılar", güçlendirme değil; `Helper`): İpucu, Geri al, Hatasız. Bölüm başı ücretsiz
  haklar, cüzdanda hak (`hint/undo/rewindTokens`), önce hak sonra toz. Mağazada tek kullanım fiyatına (5/1/5)
  `[−][X][+][Tümü]` + onaylı satın alma. Hatasız hep ücretli (doğruluğu bedava ele vermesin), aynı tahtada
  ikinci basış ücretsiz reddedilir (`checkedBoard`). Kural metni sayılardan (`s.helperRules`)
- Günlük (`core/daily*.dart`, `game/daily_*.dart`): gün 00:00 UTC, zorluk %20/55/25, tek deneme, sadece 1 ipucu
  + 10 geri al (Hatasız yok), süre çıkınca durur (telefon ölçer; sunucu "başlangıçtan beri geçenden uzun değil"
  der). Sıra: süre→hamle→yardımcı→önce gönderen. Ödül 20, hafta +25, ilk 3 75/50/25 (ertesi gün). Dondurma: başta
  1, en fazla 2, 14 çözümde +1, 150 toz. Profil adı 3-16 harf/rakam, Google Play'e bağlanır. Bölüm istatistiğini
  etkilemez. Simge 06-18 UTC güneş, diğer saatler ay
- Sunucu: Firebase Spark (Functions yok); kontroller `server/firestore.rules` (değişince `npm.cmd test` +
  `npm.cmd run deploy`). Bulmacalar önceden yüklenir (`tool/make_daily.dart` gizli seed → `server/upload_daily.mjs`,
  30 gün kala uyarır). Windows'ta `FakeDailyService`. Kimlik dosyaları git dışında (`docs/firebase-setup.md`)
- Öğretici: her derste bir yardımcı (2 İpucu, 3 Geri al, 4 Hatasız), sonda yardımcı kuralları penceresi
- Mağaza: katalog `game/cosmetics.dart` (id'ler kalıcı). 11 tema (sadece arka plan), 32 yıldız + 32 ay şekli
  (`ui/widgets/glyphs.dart`, sıra = şekil no, adlar Türkçe), 37 renk (`color.<hex>`) yıldıza VEYA aya, ikisi
  aynı renk olamaz. Envanter ana menüde ayrı (`ShopScreen(inventory: true)`)
- Reklam: kurallar `game/ads.dart` (ilk 10 bölüm yok, 3 çözümde bir geçiş reklamı sadece kazanma ekranından
  çıkarken, toz reklamı +10 günde 5). `AdMobService` (UMP izin), Windows/test `NoAdService`/`FakeAdService`.
  Şu an Google TEST kimlikleri; gerçekleri ancak mağazaya çıktıktan sonra, test cihazları eklenerek.
  Reklamsız (`AdState.adFree`): geçiş reklamı yok, toz reklamı kalır; koddan (ileride satın almadan) gelir
- Bulut kaydı `game/cloud_save.dart`: sadece Google Play'e bağlı profil, `profiles/{uid}.save` (ayarlar ve yarım
  bölüm hariç). Bağlanınca farklı kayıt → oyuncu seçer; seçmeden asla yüklenmez; reklamsızlık hiç kaybolmaz
- Kodlar: 8 karakter (`RedeemCodes.alphabet`, 0/O/1/I yok), hesap başına bir kez, `maxUses`/`expiresAt`
  kurallarda. Üretim `server/make_codes.mjs` (kodlar `server/codes/`, git dışı). Mağaza → Kod kullan
- Release R8 ile küçültülür: reflection sınıfları `android/app/proguard-rules.pro`'da korunur (WorkManager
  silinince 1.7.0-1.7.1 açılmadan kapanıyordu). Android'e dokunan her değişiklikten sonra APK telefonda denenir
- Performans: sonsuz animasyon yok (`test/ui/performance_test.dart`), semboller resim önbelleğinde, her hücre
  `RepaintBoundary`. Küçük ekran testi `test/ui/small_screen_test.dart`
- Geçiş: `openLevel` → `LoadingScreen` (`Isolate.run`). Sayfaların arka planı yok; önce eski sayfa söner
  (`ui/transitions.dart`), bütün sayfalar `fadeRoute` (`MaterialPageRoute`) olmalı
- Titreşim sadece hata ve kazanmada, kapatılabilir (`ui/haptics.dart`). Ses efektleri müziği durdurmaz (`mixWithOthers`)
- Görsel: renkler `ui/theme/app_colors.dart`, fontlar Outfit + Space Mono. Ekran görüntüleri
  `flutter test tool/screenshots_test.dart` (1080x2160, Play en fazla 2:1), öne çıkan görsel `tool/feature_graphic_test.dart`
- Sürüm: paylaşılan her APK/AAB öncesi artır (düzeltme patch, özellik minor, `+build` her derlemede +1);
  `pubspec.yaml` + `lib/version.dart` + `CHANGELOG.md` birlikte (test kontrol eder), arada "Unreleased". Etiket `v<sürüm>`

## Ortam notları
- PowerShell'de .ps1 çalışmaz (`npm.cmd`, `npx.cmd`). Terminalde `& C:\src\flutter\bin\flutter.bat`
- Claude'un kabuğu sandbox'lı: ağ yok, `pub add` ve `flutter build` kullanıcının terminal sekmesinde. adb de
  orada (sandbox'taki adb "unauthorized" görür): `C:\Users\safat\AppData\Local\Android\Sdk\platform-tools\adb.exe`
- Telefon: Galaxy A35 (`R6CX601589F`). APK'lar `dist/` (gitignore'da). Windows kaydı:
  `%APPDATA%\com.ysafa\Celestial Grid\shared_preferences.json`
- Yükleme anahtarı: `%USERPROFILE%\binario-upload.jks` + `android/key.properties` (ikisi de git dışında)

## Oturum kuralları
- Oturum başında HANDOFF.md'yi oku. "Bitirelim" denince HANDOFF.md'yi güncelle.
- Yeni istek öncekinden bağımsızsa /clear öner.
