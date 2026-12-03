# HANDOFF
_Son güncelleme: 2026-12-03_

## Şu anki hedef
C aşaması. C2 (mağaza) kodlandı, 1.5.0; kullanıcı deneyince commit + `v1.5.0` + APK.

## Son oturumda yapılanlar
- 1.3.0 (bölüm listesi, bölüm rekorları, "Hatasız") ve 1.4.0 (C1: yıldız tozu, ücretli
  geri al/ipucu/Hatasız, büyük butonlar, alt alta kazanma butonları + çalışmayan
  "2x toz · reklam" butonu) yayınlandı; APK'lar `dist/`
- C2 kodlandı (commit'lenmedi): `game/cosmetics.dart` (katalog + satın al/kullan),
  `ui/shop_screen.dart` (önizleme, Temalar/Yıldızlar/Aylar/Envanter), `cosmetic_themes.dart`,
  `SymbolStyles` (Parıltı, Kristal, Neon yıldız; İnce hilal, Dolunay, Neon ay).
  181 test geçiyor, analyze temiz
- Zorluk eğrisi kullanıcı isteğiyle aynı kaldı ("sonra bakarım"); ölçüm: 16+ bölümlerde
  ort. 6-7 verili hücre. Öneri: asgari verili 12/10/9/8, satır analizi 61'den, en fazla %40
- Kullanıcının Windows kaydı test için 25. bölümde, `tutorialDone=false`

## Sıradaki adım
1. Kullanıcı 1.5.0'ı dener → commit, `v1.5.0` etiketi, push, APK
2. C3: gerçek para + reklam (Play Billing, AdMob; Play Console/AdMob hesabı gerekir,
   gizlilik politikası ve veri güvenliği formu güncellenir). Kazanma ekranındaki reklam
   butonu (`onWatchAd`, şimdilik "yakında" der) buraya bağlanacak. Planı anlat, onay al

## Sonra
- Zorluk eğrisini kolaylaştırma (yukarıdaki öneri)
- Yayın: `docs/release-android.md`; öne çıkan görsel (1024x500) eksik
- Fikir listesi: titreşim, müzik, İngilizce

## Denenen ve işe yaramayanlar
- `.ps1` script çalıştırma — ExecutionPolicy kapalı
- Sandbox'ta `flutter pub add/get` — kullanıcı terminalinde çalıştır, sonra sandbox'ta `pub get`
- shared_preferences async testte `setMockInitialValues` çalışmaz → InMemorySharedPreferencesAsync
- `dart format` eski dosyalarda ilgisiz satırları da değiştirir → sadece yeni dosyalara uygula
- Widget testlerinde `pumpAndSettle`: sürekli animasyon varsa zaman aşımı → birkaç `pump(100ms)`;
  `tap` sonrası yeni sayfa için önce `pump()` sonra `pump(süre)`
- sed `a\` ve perl `s{}{}` içinde `\}` kaçışı kırılıyor → Edit aracı kullan
- Stack içindeki buton Expanded genişliğini almıyordu → `StackFit.passthrough`
- Test fontu (Ahem) geniş; ✦/✓ gibi karakterler gerçek fontta yok → ikon kullan

## Açık sorular
- Müzik eklensin mi? İngilizce dil desteği ne zaman?
