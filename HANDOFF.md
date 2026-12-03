# HANDOFF
_Son güncelleme: 2026-12-03_

## Şu anki hedef
C aşaması. C1 (yıldız tozu) kodlandı, 1.4.0; kullanıcı deneyince commit + etiket + APK.

## Son oturumda yapılanlar
- 1.3.0 yayınlandı (v1.3.0, `dist/CelestialGrid-1.3.0.apk`): bölüm listesi, bölüm rekorları,
  "Hatasız" butonu
- C1 kodlandı (commit'lenmedi): `game/economy.dart` (kurallar), `game/wallet.dart`,
  `ui/widgets/dust_counter.dart` (sayaç + fiyat etiketi), `PaidResult` (undo/hint/rewind
  sonucu → SnackBar), kazanma ekranında ödül. 169 test geçiyor, analyze temiz
- Zorluk eğrisi kullanıcı isteğiyle aynı kaldı ("sonra bakarım"); ölçüm: 16+ bölümlerde
  ort. 6-7 verili hücre. Öneri: asgari verili 12/10/9/8, satır analizi 61'den, en fazla %40
- Kullanıcının Windows kaydı test için 25. bölümde, `tutorialDone=false`

## Sıradaki adım
1. Kullanıcı 1.4.0'ı dener → commit, `v1.4.0` etiketi, push, APK
2. C2: tozla kozmetik mağazası (renk temaları, sembol setleri) — planı anlat, onay al
3. C3: gerçek para + reklam (Play Billing, AdMob; Play Console/AdMob hesabı, gizlilik
   politikası ve veri güvenliği formu güncellenir)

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
