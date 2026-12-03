# HANDOFF
_Son güncelleme: 2026-12-03_

## Şu anki hedef
B aşaması (1.3.0) kodlandı; kullanıcı deneyip onaylayınca commit + etiket + APK.

## Son oturumda yapılanlar
- B planı kodlandı (commit'lenmedi): `ui/levels_screen.dart` (Bölümler ızgarası, bölüm
  rekor penceresi, yarım bölümü bırakma onayı), `game/level_records.dart` + `LevelRecord`
  (`levelRecords.v1`), "Hatasız" butonu (`rewindToLastCorrect`), REKOR artık bölüm bazlı
- Sürüm 1.3.0+4'e çıkarıldı, CHANGELOG yazıldı; 155 test geçiyor, analyze temiz
- Önceki: 1.2.0 yayınlandı (etiket v1.2.0, `dist/CelestialGrid-1.2.0.apk`)
- Kullanıcının Windows kaydı test için 25. bölümde, `tutorialDone=false`
  (yedek: aynı klasörde `shared_preferences.json.bak`)

## Sıradaki adım
1. Kullanıcı Windows/telefonda dener → commit, `v1.3.0` etiketi, push
2. Kullanıcı terminalinde `flutter build apk --release` → `dist/CelestialGrid-1.3.0.apk`
3. Rekorlar 1.3.0 öncesi çözülen bölümlerde yok ("rekoru yok" yazar) — bilinçli

## Sonra
- C (en son, netleşecek): oyun parası; geri al bölüm başına 5-10 ücretsiz sonra az ücret,
  ipucu 1 ücretsiz sonra ücretli, "hatasız" ücretli; parayla kozmetik (renk temaları,
  sembol setleri); gerçek parayla oyun parası + 3 oyunda 1 reklam (Play Billing, AdMob;
  gizlilik politikası, veri güvenliği formu değişir). App Store da istenirse iOS hedefi gerekir.
- Arkadaşlarda 1.0.0 var; yeni APK'yı paylaşması önerildi
- Yayın: `docs/release-android.md`; öne çıkan görsel (1024x500) eksik
- Fikir listesi: titreşim, müzik, İngilizce

## Denenen ve işe yaramayanlar
- `.ps1` script çalıştırma — ExecutionPolicy kapalı
- Sandbox'ta `flutter pub add/get` — kullanıcı terminalinde çalıştır, sonra sandbox'ta `pub get`
- `android sdk list ndk` kalıbı eşleşmiyor; `sdk list --all` içinde paket adı `ndk/<sürüm>`
- shared_preferences async testte `setMockInitialValues` çalışmaz → InMemorySharedPreferencesAsync
- `dart format lib test` tüm dosyaları biçimlendirir → sadece değişen dosyalara uygula
- Widget testlerinde `pumpAndSettle`: sürekli animasyon (ipucu nabzı, kazanma yıldızı) varsa
  zaman aşımı → birkaç `pump(100ms)`; test ekranı 800x600 → telefon boyutu ver
- sed `a\` ile çok satır eklemek satırları birleştiriyor → Edit aracı kullan
- Test fontu (Ahem) gerçekten geniş; taşma uyarıları bazen sadece testte — yine de FittedBox ekle
- Büyük/negatif spread'li BoxShadow açık temada keskin blok gibi görünüyordu → tek yumuşak gölge

## Açık sorular
- Müzik eklensin mi? İngilizce dil desteği ne zaman?
