# HANDOFF
_Son güncelleme: 2026-12-02_

## Şu anki hedef
İş listesinin 2. adımı: core model + kurallar (Java'dan port) + testler.

## Son oturumda yapılanlar
- Ortam: gh, Flutter 3.50.1 (`C:\src\flutter`, PATH'te), Android Studio, Android SDK
  (platform 36, build-tools 36.1.0), VS 2026 C++ bileşenleri
- Flutter projesi (android, windows), lib/ altında core/game/ui/storage, Riverpod
- Yer tutucu ana ekran; widget smoke test geçiyor; ilk commit + GitHub "Binario"

## İş listesi (her biri tek oturum)
1. ~~Proje + klasör yapısı + git + GitHub; Windows'ta boş uygulama~~ ✔
2. core: model + kurallar (Java'dan port) + testler
3. core: logic_solver (kurallar kolaydan zora, açıklamalı adım) + testler
4. core: generator (seed'li, tahminsiz çözülebilirlik) + difficulty + testler
5. core: levels (zorluk eğrisi, zor bölüm) + üretim süresi ölçümü
6. UI: tahta, dokununca boş→güneş→ay, =/× işaretleri (Figma'ya yakın)
7. Canlı hata gösterimi + kazanma tespiti + kazanma ekranı
8. İpucu arayüzü: hücre vurgulama + açıklama, önce hata
9. Oyun akışı: süre, geri al, sonraki bölüm, "Zor bölüm!" uyarısı, ana menü
10. Yerel kayıt: bölüm, yarım oyun, istatistik
11. Görsel cila: Figma renkleri, animasyonlar, ikon
12. Android yayını: imzalama, mağaza sayfası, gizlilik politikası, test yayını

## Sıradaki adım
- Java reposunu incele (Board/Cell/Symbol/Constraint + kural kontrolü), port planını
  kullanıcıya anlat, onay al, sonra `lib/core/` + `test/core/` yaz.

## Denenen ve işe yaramayanlar
- `.ps1` script çalıştırma — ExecutionPolicy kapalı
- `sdkmanager --licenses` — yeni cmdline-tools'ta artık gerekmiyor; `android sdk` CLI kullan
- Sandbox'lı kabukta `flutter pub get` — paketler kullanıcı tarafında bulunamadı, build kırıldı;
  kullanıcının terminalinde `flutter pub get` çalıştırınca düzeldi

## Açık sorular
- 
