# HANDOFF
_Son güncelleme: 2026-12-03_

## Şu anki hedef
B aşaması: bölüm listesi + bölüm başına rekorlar, "hatasız son ana dön". Plan anlatıldı,
kullanıcı onayı bekleniyor (yeni oturumda planı kısaca hatırlat, onay al, sonra kodla).

## Son oturumda yapılanlar
- Sürüm 1.2.0 yayınlandı (etiket v1.2.0, APK `dist/CelestialGrid-1.2.0.apk`):
  öğretici (5 adım), sakin zorluk eğrisi, "Meydan okuma ✦", en iyi sürenin bölümü,
  dar ekran taşma düzeltmeleri. 1.1.0: kazanma ekranı büyüdü, butonlar altta, süre rekoru.
- Sürüm sistemi: CHANGELOG.md + `lib/version.dart` + ayarlarda sürüm görünür
- `--phone` Windows penceresi (393x852); README ekran görüntüleriyle yeniden yazıldı
- Unreleased: öğretici bitmediyse herkese bir kez gösterilir (commit cba2a6d, push'landı)
- Kullanıcının Windows kaydı test için 25. bölüme ayarlandı, `tutorialDone=false`
  (yedek: aynı klasörde `shared_preferences.json.bak`)
- 145 test geçiyor, analyze temiz

## Sıradaki adım (B planı — onay bekliyor)
1. Bölüm listesi: ana menüde "Bölümler" → ızgara (açık/çözülmüş ✓/meydan okuma ✦,
   sıradaki birkaç kilitli soluk), mevcut bölüme kaydır; dokununca o bölümün rekorları +
   "Oyna". Bölüm başına rekor (süre, hamle, ipucusuz) yeni kayıt anahtarıyla; kazanma
   ekranındaki REKOR etiketi bölüm rekoruna göre. Yarım bölüm varken başka bölüm açılırsa
   onay sor. Eski bölümü oynamak ilerlemeyi geri almaz (zaten öyle).
2. "Hatasız" butonu (alt satırda 4. buton): tüm dolu hücreleri doğru olan en son tahtaya
   dön; sadece yanlış hücre varken aktif; hamle geri alınan adım kadar düşer.
3. Testler, sonra sürüm 1.3.0 (CHANGELOG, etiket, APK).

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
