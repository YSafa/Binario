# Binario

## Ne yapıyor
LinkedIn Tango kurallarıyla (güneş/ay, =/×) oynanan, sonsuz bölümlü, her bulmacası
tahminsiz mantıkla çözülebilen ve adım adım açıklamalı ipucu veren mobil öncelikli
bulmaca oyunu. Eski Java sürümü (referans): https://github.com/YSafa/Java-Binario-clone

## İlk sürüm kapsamı
- Var: sonsuz bölüm (bölüm no → seed, deterministik), artan zorluk + "Zor bölüm!" uyarısı,
  açıklamalı ipucu (önce hatayı gösterir), canlı kural ihlali, geri al, süre, kazanma ekranı,
  yerel kayıt (bölüm, yarım oyun, istatistik), Figma görünümü
- Yok (bilerek): zorluk seçimi, hesap/sunucu, liderlik tablosu, reklam/satın alma,
  farklı tahta boyutları, günlük bulmaca

## Teknoloji
- Flutter 3.50 / Dart 3.14 (SDK: `C:\src\flutter`), hedef: Android + Windows
- Riverpod (`flutter_riverpod`), kayıt: `shared_preferences` (10. adımda), test: Dart unit test
- Not: Flutter 3.50'de Material `package:material_ui/material_ui.dart` paketinden gelir

## Çalıştırma
- Windows: `flutter run -d windows`
- Android: `flutter run -d <cihaz>` (`flutter devices`)
- Test: `flutter test` — Analiz: `flutter analyze`

## Klasör yapısı (lib/)
- `core/`: saf Dart oyun motoru (model, rules, logic_solver, generator, difficulty, levels)
- `game/`: oyun durumu (hamleler, geri al, süre, ipucu), core'u kullanır
- `ui/`: ana menü, oyun ekranı, ipucu paneli, kazanma ekranı
- `storage/`: bölüm ilerlemesi, yarım oyun, istatistik
- `design/figma-make/` (proje kökü): Figma Make kodu, 6. adımda kullanıcı ekleyecek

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

## Ortam notları
- PowerShell'de script çalıştırma kapalı (ExecutionPolicy); .ps1 yerine komutları doğrudan çalıştır
- Android SDK: `%LOCALAPPDATA%\Android\Sdk`; paketler yeni `android sdk install` CLI ile kuruldu
- Claude'un kabuğu sandbox'lı: oradan yapılan `flutter pub get/add` pub cache'i kullanıcıya görünmez.
  Paket ekledikten sonra `flutter pub get` ve `flutter run`'ı kullanıcının terminal sekmesinde çalıştır.

## Oturum kuralları
- Oturum başında HANDOFF.md'yi oku.
- "Bitirelim" denince HANDOFF.md'yi güncelle.
- Yeni istek öncekinden bağımsızsa /clear öner.
