import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_af.dart';
import 'app_localizations_am.dart';
import 'app_localizations_ar.dart';
import 'app_localizations_az.dart';
import 'app_localizations_be.dart';
import 'app_localizations_bg.dart';
import 'app_localizations_bn.dart';
import 'app_localizations_bs.dart';
import 'app_localizations_ca.dart';
import 'app_localizations_cs.dart';
import 'app_localizations_cy.dart';
import 'app_localizations_da.dart';
import 'app_localizations_de.dart';
import 'app_localizations_el.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_et.dart';
import 'app_localizations_eu.dart';
import 'app_localizations_fa.dart';
import 'app_localizations_fi.dart';
import 'app_localizations_fil.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_ga.dart';
import 'app_localizations_gl.dart';
import 'app_localizations_gu.dart';
import 'app_localizations_ha.dart';
import 'app_localizations_he.dart';
import 'app_localizations_hi.dart';
import 'app_localizations_hr.dart';
import 'app_localizations_hu.dart';
import 'app_localizations_hy.dart';
import 'app_localizations_id.dart';
import 'app_localizations_ig.dart';
import 'app_localizations_is.dart';
import 'app_localizations_it.dart';
import 'app_localizations_ja.dart';
import 'app_localizations_jv.dart';
import 'app_localizations_ka.dart';
import 'app_localizations_kk.dart';
import 'app_localizations_km.dart';
import 'app_localizations_kn.dart';
import 'app_localizations_ko.dart';
import 'app_localizations_ky.dart';
import 'app_localizations_lo.dart';
import 'app_localizations_lt.dart';
import 'app_localizations_lv.dart';
import 'app_localizations_mk.dart';
import 'app_localizations_ml.dart';
import 'app_localizations_mn.dart';
import 'app_localizations_mr.dart';
import 'app_localizations_ms.dart';
import 'app_localizations_mt.dart';
import 'app_localizations_my.dart';
import 'app_localizations_nb.dart';
import 'app_localizations_ne.dart';
import 'app_localizations_nl.dart';
import 'app_localizations_pa.dart';
import 'app_localizations_pl.dart';
import 'app_localizations_ps.dart';
import 'app_localizations_pt.dart';
import 'app_localizations_ro.dart';
import 'app_localizations_ru.dart';
import 'app_localizations_si.dart';
import 'app_localizations_sk.dart';
import 'app_localizations_sl.dart';
import 'app_localizations_so.dart';
import 'app_localizations_sq.dart';
import 'app_localizations_sr.dart';
import 'app_localizations_sv.dart';
import 'app_localizations_sw.dart';
import 'app_localizations_ta.dart';
import 'app_localizations_te.dart';
import 'app_localizations_th.dart';
import 'app_localizations_tk.dart';
import 'app_localizations_tr.dart';
import 'app_localizations_uk.dart';
import 'app_localizations_ur.dart';
import 'app_localizations_uz.dart';
import 'app_localizations_vi.dart';
import 'app_localizations_xh.dart';
import 'app_localizations_yo.dart';
import 'app_localizations_zh.dart';
import 'app_localizations_zu.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('af'),
    Locale('am'),
    Locale('ar'),
    Locale('az'),
    Locale('be'),
    Locale('bg'),
    Locale('bn'),
    Locale('bs'),
    Locale('ca'),
    Locale('cs'),
    Locale('cy'),
    Locale('da'),
    Locale('de'),
    Locale('el'),
    Locale('en'),
    Locale('es'),
    Locale('et'),
    Locale('eu'),
    Locale('fa'),
    Locale('fi'),
    Locale('fil'),
    Locale('fr'),
    Locale('ga'),
    Locale('gl'),
    Locale('gu'),
    Locale('ha'),
    Locale('he'),
    Locale('hi'),
    Locale('hr'),
    Locale('hu'),
    Locale('hy'),
    Locale('id'),
    Locale('ig'),
    Locale('is'),
    Locale('it'),
    Locale('ja'),
    Locale('jv'),
    Locale('ka'),
    Locale('kk'),
    Locale('km'),
    Locale('kn'),
    Locale('ko'),
    Locale('ky'),
    Locale('lo'),
    Locale('lt'),
    Locale('lv'),
    Locale('mk'),
    Locale('ml'),
    Locale('mn'),
    Locale('mr'),
    Locale('ms'),
    Locale('mt'),
    Locale('my'),
    Locale('nb'),
    Locale('ne'),
    Locale('nl'),
    Locale('pa'),
    Locale('pl'),
    Locale('ps'),
    Locale('pt'),
    Locale('ro'),
    Locale('ru'),
    Locale('si'),
    Locale('sk'),
    Locale('sl'),
    Locale('so'),
    Locale('sq'),
    Locale('sr'),
    Locale('sv'),
    Locale('sw'),
    Locale('ta'),
    Locale('te'),
    Locale('th'),
    Locale('tk'),
    Locale('tr'),
    Locale('uk'),
    Locale('ur'),
    Locale('uz'),
    Locale('vi'),
    Locale('xh'),
    Locale('yo'),
    Locale('zh'),
    Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hant'),
    Locale('zu'),
  ];

  /// No description provided for @subtitle.
  ///
  /// In tr, this message translates to:
  /// **'Yıldızlar ve aylarla bir mantık bulmacası'**
  String get subtitle;

  /// No description provided for @play.
  ///
  /// In tr, this message translates to:
  /// **'Oyna'**
  String get play;

  /// No description provided for @continueGame.
  ///
  /// In tr, this message translates to:
  /// **'Devam et'**
  String get continueGame;

  /// No description provided for @howToPlay.
  ///
  /// In tr, this message translates to:
  /// **'Nasıl oynanır?'**
  String get howToPlay;

  /// No description provided for @ok.
  ///
  /// In tr, this message translates to:
  /// **'Tamam'**
  String get ok;

  /// No description provided for @back.
  ///
  /// In tr, this message translates to:
  /// **'Geri'**
  String get back;

  /// No description provided for @level.
  ///
  /// In tr, this message translates to:
  /// **'Bölüm {n}'**
  String level(int n);

  /// No description provided for @playLevel.
  ///
  /// In tr, this message translates to:
  /// **'Oyna · Bölüm {n}'**
  String playLevel(int n);

  /// No description provided for @continueLevel.
  ///
  /// In tr, this message translates to:
  /// **'Devam et · Bölüm {n}'**
  String continueLevel(int n);

  /// No description provided for @levels.
  ///
  /// In tr, this message translates to:
  /// **'Bölümler'**
  String get levels;

  /// No description provided for @levelNotSolved.
  ///
  /// In tr, this message translates to:
  /// **'Henüz çözülmedi'**
  String get levelNotSolved;

  /// No description provided for @levelNoRecord.
  ///
  /// In tr, this message translates to:
  /// **'Bu bölümün rekoru yok. Bir daha çözünce burada görünecek.'**
  String get levelNoRecord;

  /// No description provided for @recordTime.
  ///
  /// In tr, this message translates to:
  /// **'En iyi süre'**
  String get recordTime;

  /// No description provided for @recordMoves.
  ///
  /// In tr, this message translates to:
  /// **'En az hamle'**
  String get recordMoves;

  /// No description provided for @recordNoHints.
  ///
  /// In tr, this message translates to:
  /// **'İpucusuz'**
  String get recordNoHints;

  /// No description provided for @yes.
  ///
  /// In tr, this message translates to:
  /// **'Evet'**
  String get yes;

  /// No description provided for @no.
  ///
  /// In tr, this message translates to:
  /// **'Hayır'**
  String get no;

  /// No description provided for @cancel.
  ///
  /// In tr, this message translates to:
  /// **'Vazgeç'**
  String get cancel;

  /// No description provided for @abandonTitle.
  ///
  /// In tr, this message translates to:
  /// **'Yarım bölüm'**
  String get abandonTitle;

  /// No description provided for @abandonBody.
  ///
  /// In tr, this message translates to:
  /// **'Bölüm {unfinished} yarım kaldı. Onu bırakıp Bölüm {next} açılsın mı? Yarım bölümdeki ilerleme silinir.'**
  String abandonBody(int unfinished, int next);

  /// No description provided for @challenge.
  ///
  /// In tr, this message translates to:
  /// **'Meydan okuma ✦'**
  String get challenge;

  /// No description provided for @challengeBody.
  ///
  /// In tr, this message translates to:
  /// **'Bu bölüm biraz daha düşündürecek: bir satırı ya da sütunu bütün olarak düşünmen gerekebilir.'**
  String get challengeBody;

  /// No description provided for @time.
  ///
  /// In tr, this message translates to:
  /// **'Süre'**
  String get time;

  /// No description provided for @moves.
  ///
  /// In tr, this message translates to:
  /// **'Hamle'**
  String get moves;

  /// No description provided for @levelLabel.
  ///
  /// In tr, this message translates to:
  /// **'Bölüm'**
  String get levelLabel;

  /// No description provided for @hints.
  ///
  /// In tr, this message translates to:
  /// **'İpucu'**
  String get hints;

  /// No description provided for @winTitle.
  ///
  /// In tr, this message translates to:
  /// **'Bulmaca çözüldü'**
  String get winTitle;

  /// No description provided for @nextLevel.
  ///
  /// In tr, this message translates to:
  /// **'Sonraki bölüm'**
  String get nextLevel;

  /// No description provided for @mainMenu.
  ///
  /// In tr, this message translates to:
  /// **'Ana menü'**
  String get mainMenu;

  /// No description provided for @hint.
  ///
  /// In tr, this message translates to:
  /// **'İpucu'**
  String get hint;

  /// No description provided for @hintTitle.
  ///
  /// In tr, this message translates to:
  /// **'İpucu'**
  String get hintTitle;

  /// No description provided for @hintMistakeTitle.
  ///
  /// In tr, this message translates to:
  /// **'Bir hata var'**
  String get hintMistakeTitle;

  /// No description provided for @applyHint.
  ///
  /// In tr, this message translates to:
  /// **'Yerleştir'**
  String get applyHint;

  /// No description provided for @clearCell.
  ///
  /// In tr, this message translates to:
  /// **'Temizle'**
  String get clearCell;

  /// No description provided for @close.
  ///
  /// In tr, this message translates to:
  /// **'Kapat'**
  String get close;

  /// No description provided for @undo.
  ///
  /// In tr, this message translates to:
  /// **'Geri al'**
  String get undo;

  /// No description provided for @restart.
  ///
  /// In tr, this message translates to:
  /// **'Baştan'**
  String get restart;

  /// No description provided for @rewind.
  ///
  /// In tr, this message translates to:
  /// **'Hatasız'**
  String get rewind;

  /// No description provided for @dust.
  ///
  /// In tr, this message translates to:
  /// **'Yıldız tozu'**
  String get dust;

  /// No description provided for @token.
  ///
  /// In tr, this message translates to:
  /// **'Hak'**
  String get token;

  /// No description provided for @free.
  ///
  /// In tr, this message translates to:
  /// **'Ücretsiz'**
  String get free;

  /// No description provided for @shop.
  ///
  /// In tr, this message translates to:
  /// **'Mağaza'**
  String get shop;

  /// No description provided for @shopThemes.
  ///
  /// In tr, this message translates to:
  /// **'Temalar'**
  String get shopThemes;

  /// No description provided for @shopStars.
  ///
  /// In tr, this message translates to:
  /// **'Yıldızlar'**
  String get shopStars;

  /// No description provided for @shopMoons.
  ///
  /// In tr, this message translates to:
  /// **'Aylar'**
  String get shopMoons;

  /// No description provided for @shopColors.
  ///
  /// In tr, this message translates to:
  /// **'Renkler'**
  String get shopColors;

  /// No description provided for @helpers.
  ///
  /// In tr, this message translates to:
  /// **'Yardımcılar'**
  String get helpers;

  /// A helper's name, as on the game screen's buttons.
  ///
  /// In tr, this message translates to:
  /// **'{helper, select, hint{İpucu} undo{Geri al} other{Hatasız}}'**
  String helperName(String helper);

  /// No description provided for @helperDescription.
  ///
  /// In tr, this message translates to:
  /// **'{helper, select, hint{Sıradaki adımı ve nedenini gösterir; tahtada hata varsa önce onu.} undo{Son hamleni geri alır.} other{Tahtayı son tamamen doğru haline döndürür, sonraki hamleleri geri alır.}}'**
  String helperDescription(String helper);

  /// No description provided for @ownedCount.
  ///
  /// In tr, this message translates to:
  /// **'Sende: {n}'**
  String ownedCount(int n);

  /// No description provided for @all.
  ///
  /// In tr, this message translates to:
  /// **'Tümü'**
  String get all;

  /// No description provided for @confirmPurchase.
  ///
  /// In tr, this message translates to:
  /// **'Satın alma'**
  String get confirmPurchase;

  /// No description provided for @buyHelpers.
  ///
  /// In tr, this message translates to:
  /// **'Satın al · {count} {name} · {price} toz'**
  String buyHelpers(int count, String name, int price);

  /// No description provided for @confirmHelpers.
  ///
  /// In tr, this message translates to:
  /// **'{count} {name} hakkı için {price} yıldız tozu ödenecek. Onaylıyor musun?'**
  String confirmHelpers(int count, String name, int price);

  /// No description provided for @helpersBought.
  ///
  /// In tr, this message translates to:
  /// **'{count} {name} hakkı eklendi.'**
  String helpersBought(int count, String name);

  /// No description provided for @colorFor.
  ///
  /// In tr, this message translates to:
  /// **'Renk:'**
  String get colorFor;

  /// No description provided for @forStars.
  ///
  /// In tr, this message translates to:
  /// **'Yıldızlar'**
  String get forStars;

  /// No description provided for @forMoons.
  ///
  /// In tr, this message translates to:
  /// **'Aylar'**
  String get forMoons;

  /// No description provided for @usedOnStars.
  ///
  /// In tr, this message translates to:
  /// **'Yıldızlarda'**
  String get usedOnStars;

  /// No description provided for @usedOnMoons.
  ///
  /// In tr, this message translates to:
  /// **'Aylarda'**
  String get usedOnMoons;

  /// where: usedOnStars or usedOnMoons.
  ///
  /// In tr, this message translates to:
  /// **'{where} kullanılıyor'**
  String usedOn(String where);

  /// No description provided for @colorTaken.
  ///
  /// In tr, this message translates to:
  /// **'Bu renk {where, select, moons{aylarda} other{yıldızlarda}} kullanılıyor. Yıldızlar ve aylar aynı renkte olamaz.'**
  String colorTaken(String where);

  /// No description provided for @inventory.
  ///
  /// In tr, this message translates to:
  /// **'Envanter'**
  String get inventory;

  /// No description provided for @inUse.
  ///
  /// In tr, this message translates to:
  /// **'Kullanılıyor'**
  String get inUse;

  /// No description provided for @owned.
  ///
  /// In tr, this message translates to:
  /// **'Sahipsin'**
  String get owned;

  /// No description provided for @use.
  ///
  /// In tr, this message translates to:
  /// **'Kullan'**
  String get use;

  /// No description provided for @buyFor.
  ///
  /// In tr, this message translates to:
  /// **'Satın al · {price} yıldız tozu'**
  String buyFor(int price);

  /// No description provided for @bought.
  ///
  /// In tr, this message translates to:
  /// **'Satın alındı ve kullanılıyor.'**
  String get bought;

  /// No description provided for @appearance.
  ///
  /// In tr, this message translates to:
  /// **'Görünüm: {theme} · {star} ({starColor}) · {moon} ({moonColor})'**
  String appearance(
    String theme,
    String star,
    String starColor,
    String moon,
    String moonColor,
  );

  /// Background theme names; the select keys are the ids in game/cosmetics.dart.
  ///
  /// In tr, this message translates to:
  /// **'{id, select, night{Gece} sunset{Gün batımı} ocean{Okyanus} forest{Orman} lavender{Lavanta} aurora{Kuzey ışıkları} desert{Çöl} glacier{Buzul} nebula{Galaksi} coral{Resif} midnight{Gece yarısı} other{?}}'**
  String themeName(String id);

  /// Star shape names; keys are the ids after 'star.'.
  ///
  /// In tr, this message translates to:
  /// **'{id, select, solar{Güneş} nova{Işıltı} polar{Kutup} vega{Çoban} halo{Hale} aurora{Tan} comet{Kuyruklu} zenith{Doruk} ember{Kor} astra{Gökçe} lyra{Lir} sirius{Akyıldız} dawn{Şafak} pulse{Nabız} prism{Prizma} cosmos{Evren} flare{Alev} arctic{Ayaz} lotus{Nilüfer} ion{İyon} crown{Taç} echo{Yankı} orbit{Yörünge} radiant{Parıltı} solstice{Gündönümü} mirage{Serap} nebula{Bulutsu} photon{Foton} celeste{Gök} equinox{Ekinoks} lumen{Işık} quasar{Kuasar} other{?}}'**
  String starName(String id);

  /// Moon shape names; keys are the ids after 'moon.'.
  ///
  /// In tr, this message translates to:
  /// **'{id, select, luna{Hilal} dusk{Alacakaranlık} eclipse{Tutulma} tide{Gelgit} selene{Dolunay} noctis{Karanlık} crescent{Krater} velvet{Kadife} indigo{Gece mavisi} twilight{Akşam} dream{Düş} misty{Sisli} opal{Opal} bluehour{Mavi saat} iris{Süsen} astral{Yıldızlı} rosemoon{Gülay} coral{Mercan} blush{Kızıl} amethyst{Mor taş} lavender{Ebru} marine{Derya} lagoon{Koy} mint{Ferah} jade{Yeşim} pearl{İnci} frost{Kırağı} silver{Gümüş} cloud{Pamuk} moonstone{Aytaşı} horizon{Ufuk} aether{Esir} other{?}}'**
  String moonName(String id);

  /// Symbol colour names; keys are 'c' + the hex after 'color.'.
  ///
  /// In tr, this message translates to:
  /// **'{id, select, cf2c94c{Altın} cb692f6{Mor} cfde047{Limon} cfbbf24{Ayçiçeği} cf59e0b{Kehribar} cd97706{Bal} cfdba74{Şeftali} cfb923c{Mandalina} cf97316{Turuncu} cff8a5b{Somon} cfb7185{Gül} cfda4af{Pudra} cf472b6{Pembe} cf0abfc{Orkide} ce879f9{Fuşya} cd8b4fe{Leylak} cc084fc{Ametist} ca78bfa{Menekşe} c8b5cf6{Üzüm} ca5b4fc{Bulut} c818cf8{Çivit} c7c83fd{İris} c6366f1{İndigo} c93c5fd{Buz mavisi} c60a5fa{Gök mavisi} c38bdf8{Deniz} c0ea5e9{Safir} c67e8f9{Akuamarin} c22d3ee{Turkuaz} c5eead4{Su yeşili} c2dd4bf{Lagün} c14b8a6{Deniz yeşili} c6ee7b7{Nane} c86efac{Filiz} ca3e635{Misket} cbef264{Fıstık} cd9f99d{Çay yeşili} other{?}}'**
  String colorName(String id);

  /// No description provided for @watchAdDouble.
  ///
  /// In tr, this message translates to:
  /// **'2x yıldız tozu · Reklam izle'**
  String get watchAdDouble;

  /// No description provided for @dustAdOffer.
  ///
  /// In tr, this message translates to:
  /// **'Reklam izle +{dust}'**
  String dustAdOffer(int dust);

  /// No description provided for @dustEarned.
  ///
  /// In tr, this message translates to:
  /// **'+{dust} yıldız tozu kazandın.'**
  String dustEarned(int dust);

  /// No description provided for @rewardDoubled.
  ///
  /// In tr, this message translates to:
  /// **'Ödül ikiye katlandı: +{dust} yıldız tozu.'**
  String rewardDoubled(int dust);

  /// No description provided for @adUnavailable.
  ///
  /// In tr, this message translates to:
  /// **'Şu an reklam yüklenemedi. Biraz sonra tekrar dene.'**
  String get adUnavailable;

  /// No description provided for @privacyOptions.
  ///
  /// In tr, this message translates to:
  /// **'Gizlilik seçenekleri'**
  String get privacyOptions;

  /// No description provided for @notEnoughDust.
  ///
  /// In tr, this message translates to:
  /// **'Yeterli yıldız tozun yok. Bölüm çözerek kazanabilirsin.'**
  String get notEnoughDust;

  /// No description provided for @noMistakes.
  ///
  /// In tr, this message translates to:
  /// **'Hata yok, tahtan doğru gidiyor.'**
  String get noMistakes;

  /// No description provided for @alreadyChecked.
  ///
  /// In tr, this message translates to:
  /// **'Bu tahtayı zaten kontrol ettin. Önce yeni bir hamle yap.'**
  String get alreadyChecked;

  /// No description provided for @dustBalance.
  ///
  /// In tr, this message translates to:
  /// **'{dust} yıldız tozu · {hintTokens} ipucu hakkı · {undoTokens} geri al hakkı'**
  String dustBalance(int dust, int hintTokens, int undoTokens);

  /// No description provided for @rewardTokens.
  ///
  /// In tr, this message translates to:
  /// **'+{hints} ipucu hakkı, +{undos} geri al hakkı'**
  String rewardTokens(int hints, int undos);

  /// No description provided for @settings.
  ///
  /// In tr, this message translates to:
  /// **'Ayarlar'**
  String get settings;

  /// No description provided for @sfxVolume.
  ///
  /// In tr, this message translates to:
  /// **'Efekt sesi'**
  String get sfxVolume;

  /// No description provided for @darkTheme.
  ///
  /// In tr, this message translates to:
  /// **'Karanlık tema'**
  String get darkTheme;

  /// No description provided for @vibration.
  ///
  /// In tr, this message translates to:
  /// **'Titreşim'**
  String get vibration;

  /// No description provided for @language.
  ///
  /// In tr, this message translates to:
  /// **'Dil'**
  String get language;

  /// No description provided for @languageSoon.
  ///
  /// In tr, this message translates to:
  /// **'Yakında'**
  String get languageSoon;

  /// No description provided for @backToMenu.
  ///
  /// In tr, this message translates to:
  /// **'Ana menüye dön'**
  String get backToMenu;

  /// No description provided for @versionLabel.
  ///
  /// In tr, this message translates to:
  /// **'Celestial Grid · Sürüm {version}'**
  String versionLabel(String version);

  /// No description provided for @tutorial.
  ///
  /// In tr, this message translates to:
  /// **'Öğretici'**
  String get tutorial;

  /// No description provided for @openTutorial.
  ///
  /// In tr, this message translates to:
  /// **'Öğreticiyi aç'**
  String get openTutorial;

  /// No description provided for @skip.
  ///
  /// In tr, this message translates to:
  /// **'Atla'**
  String get skip;

  /// No description provided for @start.
  ///
  /// In tr, this message translates to:
  /// **'Başla'**
  String get start;

  /// No description provided for @tutorialWrong.
  ///
  /// In tr, this message translates to:
  /// **'Henüz değil, bir kez daha dokun.'**
  String get tutorialWrong;

  /// No description provided for @tutorialWell.
  ///
  /// In tr, this message translates to:
  /// **'Harika!'**
  String get tutorialWell;

  /// No description provided for @tutorialProgress.
  ///
  /// In tr, this message translates to:
  /// **'{step} / {total}'**
  String tutorialProgress(int step, int total);

  /// Tutorial lesson titles; keys are the lesson ids in game/tutorial.dart.
  ///
  /// In tr, this message translates to:
  /// **'{lesson, select, tap{Dokun ve yerleştir} pair{Yan yana en fazla iki} lineFull{Yarısı yıldız, yarısı ay} constraint{= ve × işaretleri} other{Hazırsın!}}'**
  String tutorialTitle(String lesson);

  /// No description provided for @tutorialBody.
  ///
  /// In tr, this message translates to:
  /// **'{lesson, select, tap{Bir hücreye her dokunduğunda boş → yıldız → ay sırasıyla değişir. Parlayan hücreye bir yıldız koy.} pair{Bir satırda ya da sütunda üç aynı sembol yan yana gelemez. Takıldığında İpucu yardım eder: aşağıdaki İpucu düğmesine bas.} lineFull{Her satırda ve sütunda 3 yıldız ve 3 ay bulunur. Bu satıra yanlışlıkla dördüncü bir ay konmuş. Geri al son hamleni geri alır: Geri al düğmesine bas.} constraint{= ile bağlı hücreler aynı, × ile bağlı hücreler farklı olur. Son iki hamlende hata var. Hatasız, tahtayı son tamamen doğru haline döndürür: Hatasız düğmesine bas.} other{Her bulmaca tahmin yapmadan, sadece mantıkla çözülür. İpucu, Geri al ve Hatasız her bölümde yanında. Keyifli oyunlar!}}'**
  String tutorialBody(String lesson);

  /// A lesson's text once its helper was pressed (only pair, lineFull and constraint have one).
  ///
  /// In tr, this message translates to:
  /// **'{lesson, select, pair{İpucu sıradaki adımı ve nedenini gösterir: işaretli iki ayın yanına üçüncü bir ay gelemez. Parlayan hücreye yıldız koy.} lineFull{Ay geri alındı. Satırda zaten 3 ay var; son hücreye ne gelmeli?} constraint{Hatalı hamleler geri alındı. Komşu hücre ay ve aralarında = var; parlayan hücreye ne gelmeli?} other{}}'**
  String tutorialAfterHelper(String lesson);

  /// No description provided for @helpersAndRewards.
  ///
  /// In tr, this message translates to:
  /// **'Yardımcılar ve ödüller'**
  String get helpersAndRewards;

  /// No description provided for @helperRuleFree.
  ///
  /// In tr, this message translates to:
  /// **'Her bölümde {hints} ücretsiz ipucu ve {undos} ücretsiz geri al hakkın var.'**
  String helperRuleFree(int hints, int undos);

  /// No description provided for @helperRuleMilestone.
  ///
  /// In tr, this message translates to:
  /// **'Her {every}. bölümü ilk kez çözünce +{hints} ipucu ve +{undos} geri al hakkı kazanırsın.'**
  String helperRuleMilestone(int every, int hints, int undos);

  /// No description provided for @helperRulePrices.
  ///
  /// In tr, this message translates to:
  /// **'Ücretsiz hakların ve kazandığın haklar bitince yardımcılar yıldız tozuyla ödenir: ipucu {hint}, geri al {undo}, Hatasız {rewind} toz. Mağazadaki Yardımcılar sekmesinden önceden de alabilirsin.'**
  String helperRulePrices(int hint, int undo, int rewind);

  /// No description provided for @helperRuleCheck.
  ///
  /// In tr, this message translates to:
  /// **'Hatasız aynı tahtayı iki kez kontrol etmez; tekrar kullanmak için önce yeni bir hamle yap.'**
  String get helperRuleCheck;

  /// No description provided for @helperRuleRewards.
  ///
  /// In tr, this message translates to:
  /// **'Yeni bir bölümü ilk kez çözünce {reward} yıldız tozu, ipucusuz çözersen +{bonus} daha kazanırsın. Meydan okuma bölümlerinde ödül {multiplier} katıdır.'**
  String helperRuleRewards(int reward, int bonus, int multiplier);

  /// No description provided for @statsTitle.
  ///
  /// In tr, this message translates to:
  /// **'İstatistikler'**
  String get statsTitle;

  /// No description provided for @statSolved.
  ///
  /// In tr, this message translates to:
  /// **'Çözülen'**
  String get statSolved;

  /// No description provided for @statBest.
  ///
  /// In tr, this message translates to:
  /// **'En iyi süre'**
  String get statBest;

  /// No description provided for @statAverage.
  ///
  /// In tr, this message translates to:
  /// **'Ortalama'**
  String get statAverage;

  /// No description provided for @statNoHints.
  ///
  /// In tr, this message translates to:
  /// **'İpucusuz çözülen'**
  String get statNoHints;

  /// No description provided for @statLevel.
  ///
  /// In tr, this message translates to:
  /// **'Şu anki bölüm'**
  String get statLevel;

  /// No description provided for @statTotal.
  ///
  /// In tr, this message translates to:
  /// **'Toplam süre'**
  String get statTotal;

  /// No description provided for @statHintsUsed.
  ///
  /// In tr, this message translates to:
  /// **'Kullanılan ipucu'**
  String get statHintsUsed;

  /// No description provided for @statFewestMoves.
  ///
  /// In tr, this message translates to:
  /// **'En az hamle'**
  String get statFewestMoves;

  /// No description provided for @statAverageMoves.
  ///
  /// In tr, this message translates to:
  /// **'Ortalama hamle'**
  String get statAverageMoves;

  /// A record value with the level it was set in: 01:48 (B12). B is short for level.
  ///
  /// In tr, this message translates to:
  /// **'{value} (B{level})'**
  String valueWithLevel(String value, int level);

  /// No description provided for @newRecord.
  ///
  /// In tr, this message translates to:
  /// **'Yeni rekor!'**
  String get newRecord;

  /// No description provided for @record.
  ///
  /// In tr, this message translates to:
  /// **'Rekor'**
  String get record;

  /// No description provided for @statsEmpty.
  ///
  /// In tr, this message translates to:
  /// **'Henüz çözülmüş bölüm yok. İlk bölümü bitirince istatistiklerin burada görünecek.'**
  String get statsEmpty;

  /// No description provided for @rule1.
  ///
  /// In tr, this message translates to:
  /// **'Her hücreye bir yıldız ya da ay koy. Dokundukça boş → yıldız → ay → boş olarak değişir.'**
  String get rule1;

  /// No description provided for @rule2.
  ///
  /// In tr, this message translates to:
  /// **'Bir satırda veya sütunda yan yana en fazla iki aynı sembol olabilir.'**
  String get rule2;

  /// No description provided for @rule3.
  ///
  /// In tr, this message translates to:
  /// **'Her satır ve sütunda 3 yıldız ve 3 ay bulunur.'**
  String get rule3;

  /// No description provided for @rule4.
  ///
  /// In tr, this message translates to:
  /// **'= ile bağlı hücreler aynı, × ile bağlı hücreler farklı olmalı.'**
  String get rule4;

  /// No description provided for @rule5.
  ///
  /// In tr, this message translates to:
  /// **'Her bulmaca tahmin yapmadan, sadece mantıkla çözülebilir. Takılırsan İpucu sana bir sonraki adımı ve nedenini gösterir.'**
  String get rule5;

  /// No description provided for @hintThreeInARow.
  ///
  /// In tr, this message translates to:
  /// **'Yan yana üç aynı sembol olamaz. İşaretli hücrelerden birini değiştir.'**
  String get hintThreeInARow;

  /// No description provided for @hintTooManyInLine.
  ///
  /// In tr, this message translates to:
  /// **'Her satır ve sütunda 3 yıldız ve 3 ay olmalı. İşaretli {line, select, row{satırda} other{sütunda}} bu sembolden fazla var.'**
  String hintTooManyInLine(String line);

  /// No description provided for @hintSameBroken.
  ///
  /// In tr, this message translates to:
  /// **'= ile bağlı hücreler aynı sembolü taşımalı.'**
  String get hintSameBroken;

  /// No description provided for @hintDifferentBroken.
  ///
  /// In tr, this message translates to:
  /// **'× ile bağlı hücreler farklı sembol taşımalı.'**
  String get hintDifferentBroken;

  /// No description provided for @hintWrongCell.
  ///
  /// In tr, this message translates to:
  /// **'İşaretli hücre yanlış. Şu an bir kural bozulmuyor ama bu sembolle bulmaca çözülemez. Hücreyi temizle.'**
  String get hintWrongCell;

  /// No description provided for @hintReveal.
  ///
  /// In tr, this message translates to:
  /// **'İşaretli hücre {symbol, select, star{yıldız} other{ay}} olmalı.'**
  String hintReveal(String symbol);

  /// symbol: what the marked cell must be; other: the opposite symbol.
  ///
  /// In tr, this message translates to:
  /// **'Yan yana iki {other, select, star{yıldız} other{ay}} var. Üç {other, select, star{yıldız} other{ay}} yan yana gelemeyeceği için işaretli hücre {symbol, select, star{yıldız} other{ay}} olmalı.'**
  String hintPair(String symbol, String other);

  /// No description provided for @hintSandwich.
  ///
  /// In tr, this message translates to:
  /// **'İki {other, select, star{yıldız} other{ay}} arasında tek bir boşluk var. Oraya {other, select, star{yıldız} other{ay}} gelirse üç {other, select, star{yıldız} other{ay}} yan yana olur, bu yüzden işaretli hücre {symbol, select, star{yıldız} other{ay}} olmalı.'**
  String hintSandwich(String symbol, String other);

  /// No description provided for @hintConstraintSame.
  ///
  /// In tr, this message translates to:
  /// **'= işareti iki hücrenin aynı olmasını ister. Komşusu {symbol, select, star{yıldız} other{ay}} olduğu için işaretli hücre de {symbol, select, star{yıldız} other{ay}} olmalı.'**
  String hintConstraintSame(String symbol);

  /// No description provided for @hintConstraintDifferent.
  ///
  /// In tr, this message translates to:
  /// **'× işareti iki hücrenin farklı olmasını ister. Komşusu {other, select, star{yıldız} other{ay}} olduğu için işaretli hücre {symbol, select, star{yıldız} other{ay}} olmalı.'**
  String hintConstraintDifferent(String symbol, String other);

  /// No description provided for @hintLineFull.
  ///
  /// In tr, this message translates to:
  /// **'Bu {line, select, row{satırda} other{sütunda}} zaten 3 {other, select, star{yıldız} other{ay}} var. Kalan hücreler {symbol, select, star{yıldız} other{ay}} olmalı.'**
  String hintLineFull(String line, String symbol, String other);

  /// No description provided for @hintLineAnalysis.
  ///
  /// In tr, this message translates to:
  /// **'Bu {line, select, row{satırı} other{sütunu}} kurallara uygun doldurmanın her yolunda işaretli hücre {symbol, select, star{yıldız} other{ay}} çıkıyor. {line, select, row{Satırdaki} other{Sütundaki}} boşlukları ve işaretleri birlikte düşün.'**
  String hintLineAnalysis(String line, String symbol);

  /// No description provided for @daily.
  ///
  /// In tr, this message translates to:
  /// **'Günlük bulmaca'**
  String get daily;

  /// No description provided for @dailyWithDifficulty.
  ///
  /// In tr, this message translates to:
  /// **'Günlük bulmaca · {difficulty}'**
  String dailyWithDifficulty(String difficulty);

  /// No description provided for @continueDaily.
  ///
  /// In tr, this message translates to:
  /// **'Günlüğe devam et'**
  String get continueDaily;

  /// No description provided for @todaysRanking.
  ///
  /// In tr, this message translates to:
  /// **'Bugünün sıralaması · #{rank}'**
  String todaysRanking(int rank);

  /// No description provided for @nextDailyIn.
  ///
  /// In tr, this message translates to:
  /// **'Yeni bulmaca: {time}'**
  String nextDailyIn(String time);

  /// No description provided for @hoursMinutes.
  ///
  /// In tr, this message translates to:
  /// **'{hours} sa {minutes} dk'**
  String hoursMinutes(int hours, int minutes);

  /// No description provided for @difficultyEasy.
  ///
  /// In tr, this message translates to:
  /// **'Kolay'**
  String get difficultyEasy;

  /// No description provided for @difficultyMedium.
  ///
  /// In tr, this message translates to:
  /// **'Orta'**
  String get difficultyMedium;

  /// No description provided for @difficultyHard.
  ///
  /// In tr, this message translates to:
  /// **'Zor'**
  String get difficultyHard;

  /// No description provided for @dailyLabel.
  ///
  /// In tr, this message translates to:
  /// **'Günlük'**
  String get dailyLabel;

  /// No description provided for @dailyStartBody.
  ///
  /// In tr, this message translates to:
  /// **'Sadece ilk denemen sayılır. Bulmacadan çıkınca süre durur.'**
  String get dailyStartBody;

  /// No description provided for @dailyHelpers.
  ///
  /// In tr, this message translates to:
  /// **'Bu bulmacadaki yardımcılar: İpucu ×{hints}, Geri al ×{undos}. Hatasız yok.'**
  String dailyHelpers(int hints, int undos);

  /// No description provided for @dailyStart.
  ///
  /// In tr, this message translates to:
  /// **'Başla'**
  String get dailyStart;

  /// No description provided for @dailyOfflineTitle.
  ///
  /// In tr, this message translates to:
  /// **'İnternet yok'**
  String get dailyOfflineTitle;

  /// No description provided for @dailyOfflineBody.
  ///
  /// In tr, this message translates to:
  /// **'Günlük bulmaca için internet bağlantısı gerekli. Bağlanınca tekrar dene.'**
  String get dailyOfflineBody;

  /// No description provided for @dailyNotReady.
  ///
  /// In tr, this message translates to:
  /// **'Bugünün bulmacası henüz hazır değil. Biraz sonra tekrar dene.'**
  String get dailyNotReady;

  /// No description provided for @dailyClosed.
  ///
  /// In tr, this message translates to:
  /// **'Bu günün bulmacası kapandı. Yeni bulmaca 00:00 UTC\'de başlar.'**
  String get dailyClosed;

  /// No description provided for @dailyFailed.
  ///
  /// In tr, this message translates to:
  /// **'Bir sorun oldu. Biraz sonra tekrar dene.'**
  String get dailyFailed;

  /// No description provided for @dailyHelperUsedUp.
  ///
  /// In tr, this message translates to:
  /// **'Bu bulmacada bu yardımcının hakkı bitti.'**
  String get dailyHelperUsedUp;

  /// No description provided for @profileNameTitle.
  ///
  /// In tr, this message translates to:
  /// **'Profil adı'**
  String get profileNameTitle;

  /// No description provided for @profileNameBody.
  ///
  /// In tr, this message translates to:
  /// **'Sıralamada bu adla görüneceksin. {min}–{max} harf ya da rakam, kelimeler arasında tek boşluk.'**
  String profileNameBody(int min, int max);

  /// No description provided for @profileNameHint.
  ///
  /// In tr, this message translates to:
  /// **'Adın'**
  String get profileNameHint;

  /// No description provided for @profileNameInvalid.
  ///
  /// In tr, this message translates to:
  /// **'Bu ad kurallara uymuyor.'**
  String get profileNameInvalid;

  /// No description provided for @save.
  ///
  /// In tr, this message translates to:
  /// **'Kaydet'**
  String get save;

  /// No description provided for @dailySending.
  ///
  /// In tr, this message translates to:
  /// **'Sonuç gönderiliyor…'**
  String get dailySending;

  /// No description provided for @dailySendFailed.
  ///
  /// In tr, this message translates to:
  /// **'Sonuç gönderilemedi. İnternete bağlanınca tekrar gönderilecek.'**
  String get dailySendFailed;

  /// No description provided for @retry.
  ///
  /// In tr, this message translates to:
  /// **'Tekrar dene'**
  String get retry;

  /// No description provided for @dailyYourRank.
  ///
  /// In tr, this message translates to:
  /// **'Sıran: {rank} / {players}'**
  String dailyYourRank(int rank, int players);

  /// No description provided for @leaderboard.
  ///
  /// In tr, this message translates to:
  /// **'Sıralama'**
  String get leaderboard;

  /// No description provided for @leaderboardToday.
  ///
  /// In tr, this message translates to:
  /// **'Bugün'**
  String get leaderboardToday;

  /// No description provided for @leaderboardYesterday.
  ///
  /// In tr, this message translates to:
  /// **'Dün'**
  String get leaderboardYesterday;

  /// No description provided for @leaderboardNote.
  ///
  /// In tr, this message translates to:
  /// **'Gün 00:00 UTC\'de değişir'**
  String get leaderboardNote;

  /// No description provided for @leaderboardEmpty.
  ///
  /// In tr, this message translates to:
  /// **'Henüz kimse çözmedi.'**
  String get leaderboardEmpty;

  /// No description provided for @leaderboardNotPlayed.
  ///
  /// In tr, this message translates to:
  /// **'Bu günün bulmacasını çözmedin.'**
  String get leaderboardNotPlayed;

  /// No description provided for @leaderboardPrizes.
  ///
  /// In tr, this message translates to:
  /// **'İlk üçe ödül: {first} / {second} / {third} yıldız tozu'**
  String leaderboardPrizes(int first, int second, int third);

  /// No description provided for @streakTitle.
  ///
  /// In tr, this message translates to:
  /// **'Günlük seri'**
  String get streakTitle;

  /// No description provided for @streakDays.
  ///
  /// In tr, this message translates to:
  /// **'{n} gün'**
  String streakDays(int n);

  /// No description provided for @streakFreezes.
  ///
  /// In tr, this message translates to:
  /// **'Dondurma: {have} / {max}'**
  String streakFreezes(int have, int max);

  /// No description provided for @streakRules.
  ///
  /// In tr, this message translates to:
  /// **'Günlük bulmacayı her gün çözünce serin büyür. Kaçırdığın bir günü dondurma kurtarır ama seriye eklemez. Her {week} günde bir +{bonus} yıldız tozu kazanırsın.'**
  String streakRules(int week, int bonus);

  /// No description provided for @streakFreezeRefill.
  ///
  /// In tr, this message translates to:
  /// **'{solves} günlük bulmaca daha çözünce 1 dondurma kazanırsın.'**
  String streakFreezeRefill(int solves);

  /// No description provided for @streakFreezeFull.
  ///
  /// In tr, this message translates to:
  /// **'Dondurmaların tam. Birini kullanınca yenisi birikmeye başlar.'**
  String get streakFreezeFull;

  /// No description provided for @prizeTitle.
  ///
  /// In tr, this message translates to:
  /// **'Tebrikler!'**
  String get prizeTitle;

  /// No description provided for @prizeBody.
  ///
  /// In tr, this message translates to:
  /// **'Dünkü günlük bulmacada {rank}. oldun! +{dust} yıldız tozu'**
  String prizeBody(int rank, int dust);

  /// No description provided for @freezeName.
  ///
  /// In tr, this message translates to:
  /// **'Seri dondurma'**
  String get freezeName;

  /// No description provided for @freezeInfo.
  ///
  /// In tr, this message translates to:
  /// **'Günlük bulmacayı kaçırdığın bir günde serini korur. En fazla {max} tane tutabilirsin.'**
  String freezeInfo(int max);

  /// No description provided for @freezeBuy.
  ///
  /// In tr, this message translates to:
  /// **'Al'**
  String get freezeBuy;

  /// No description provided for @freezeConfirm.
  ///
  /// In tr, this message translates to:
  /// **'{price} yıldız tozuna 1 seri dondurma alınsın mı?'**
  String freezeConfirm(int price);

  /// No description provided for @freezeBought.
  ///
  /// In tr, this message translates to:
  /// **'Seri dondurma alındı.'**
  String get freezeBought;

  /// No description provided for @profileName.
  ///
  /// In tr, this message translates to:
  /// **'Profil adı'**
  String get profileName;

  /// No description provided for @change.
  ///
  /// In tr, this message translates to:
  /// **'Değiştir'**
  String get change;

  /// No description provided for @freezeFull.
  ///
  /// In tr, this message translates to:
  /// **'En fazla {max} dondurma tutabilirsin.'**
  String freezeFull(int max);

  /// No description provided for @googlePlay.
  ///
  /// In tr, this message translates to:
  /// **'Google Play'**
  String get googlePlay;

  /// No description provided for @linkGooglePlay.
  ///
  /// In tr, this message translates to:
  /// **'Bağla'**
  String get linkGooglePlay;

  /// No description provided for @linkedGooglePlay.
  ///
  /// In tr, this message translates to:
  /// **'Bağlı'**
  String get linkedGooglePlay;

  /// No description provided for @linkedGooglePlayDone.
  ///
  /// In tr, this message translates to:
  /// **'Profilin Google Play\'e bağlandı. Yeni telefonda da bağlayınca adın, serin ve ilerlemen gelir.'**
  String get linkedGooglePlayDone;

  /// No description provided for @linkedGooglePlaySwitched.
  ///
  /// In tr, this message translates to:
  /// **'Bu Google Play hesabındaki profile geçildi.'**
  String get linkedGooglePlaySwitched;

  /// No description provided for @linkFailed.
  ///
  /// In tr, this message translates to:
  /// **'Google Play\'e bağlanılamadı. Tekrar dene.'**
  String get linkFailed;

  /// No description provided for @levelBoardSignIn.
  ///
  /// In tr, this message translates to:
  /// **'Bölüm sıralaması Google Play hesabınla çalışır. Ayarlar\'dan profilini Google Play\'e bağla.'**
  String get levelBoardSignIn;

  /// No description provided for @levelBoardNote.
  ///
  /// In tr, this message translates to:
  /// **'Google Play Oyunlar\'da en yüksek bölümü çözenler'**
  String get levelBoardNote;

  /// No description provided for @leaderboardLevels.
  ///
  /// In tr, this message translates to:
  /// **'Bölüm'**
  String get leaderboardLevels;

  /// No description provided for @noHelpersBadge.
  ///
  /// In tr, this message translates to:
  /// **'Yardımcısız'**
  String get noHelpersBadge;

  /// No description provided for @dailyPlayedOnDevice.
  ///
  /// In tr, this message translates to:
  /// **'Bugünün günlük bulmacası bu telefonda başka bir profille oynandı. Yarın yeni bulmaca seni bekliyor.'**
  String get dailyPlayedOnDevice;

  /// No description provided for @unlinkTitle.
  ///
  /// In tr, this message translates to:
  /// **'Google Play bağlantısı kesilsin mi?'**
  String get unlinkTitle;

  /// No description provided for @unlinkBody.
  ///
  /// In tr, this message translates to:
  /// **'İlerlemen bu telefonda kalır; bulut kaydın, adın ve serin Google Play hesabında durur. Başka bir hesaba geçmek için önce Play Oyunlar uygulamasından hesabını değiştir, sonra burada yeniden Bağla\'ya bas.'**
  String get unlinkBody;

  /// No description provided for @unlink.
  ///
  /// In tr, this message translates to:
  /// **'Bağlantıyı kes'**
  String get unlink;

  /// No description provided for @unlinkDone.
  ///
  /// In tr, this message translates to:
  /// **'Google Play bağlantısı kesildi.'**
  String get unlinkDone;

  /// No description provided for @adFreeActive.
  ///
  /// In tr, this message translates to:
  /// **'Reklamsız'**
  String get adFreeActive;

  /// No description provided for @redeemCode.
  ///
  /// In tr, this message translates to:
  /// **'Kod kullan'**
  String get redeemCode;

  /// No description provided for @redeemCodeBody.
  ///
  /// In tr, this message translates to:
  /// **'Sana verilen kodu yaz. Her kod bir hesapta bir kez kullanılabilir.'**
  String get redeemCodeBody;

  /// No description provided for @redeem.
  ///
  /// In tr, this message translates to:
  /// **'Kullan'**
  String get redeem;

  /// No description provided for @codeInvalid.
  ///
  /// In tr, this message translates to:
  /// **'Bu kod geçersiz. Harfleri kontrol et.'**
  String get codeInvalid;

  /// No description provided for @codeAlreadyUsed.
  ///
  /// In tr, this message translates to:
  /// **'Bu kodu zaten kullandın.'**
  String get codeAlreadyUsed;

  /// No description provided for @codeUsedUp.
  ///
  /// In tr, this message translates to:
  /// **'Bu kodun kullanım hakkı doldu.'**
  String get codeUsedUp;

  /// No description provided for @codeExpired.
  ///
  /// In tr, this message translates to:
  /// **'Bu kodun süresi doldu.'**
  String get codeExpired;

  /// No description provided for @codeOffline.
  ///
  /// In tr, this message translates to:
  /// **'Kod kullanmak için internet bağlantısı gerekli.'**
  String get codeOffline;

  /// No description provided for @codeRedeemed.
  ///
  /// In tr, this message translates to:
  /// **'Kod kullanıldı'**
  String get codeRedeemed;

  /// No description provided for @codeRewardDust.
  ///
  /// In tr, this message translates to:
  /// **'+{dust} yıldız tozu'**
  String codeRewardDust(int dust);

  /// No description provided for @codeRewardTokens.
  ///
  /// In tr, this message translates to:
  /// **'+{count} {name} hakkı'**
  String codeRewardTokens(int count, String name);

  /// No description provided for @codeRewardAdFree.
  ///
  /// In tr, this message translates to:
  /// **'Reklamlar kaldırıldı'**
  String get codeRewardAdFree;

  /// No description provided for @codeRewardItem.
  ///
  /// In tr, this message translates to:
  /// **'Yeni: {name}'**
  String codeRewardItem(String name);

  /// No description provided for @codeRewardNothingNew.
  ///
  /// In tr, this message translates to:
  /// **'Bu koddakilerin hepsine zaten sahipsin.'**
  String get codeRewardNothingNew;

  /// No description provided for @codeAdFreeLinkTip.
  ///
  /// In tr, this message translates to:
  /// **'Google Play\'e bağlarsan reklamsızlık yeni telefonuna da gelir (Ayarlar).'**
  String get codeAdFreeLinkTip;

  /// No description provided for @shopDust.
  ///
  /// In tr, this message translates to:
  /// **'Toz'**
  String get shopDust;

  /// No description provided for @dustPack.
  ///
  /// In tr, this message translates to:
  /// **'{dust} yıldız tozu'**
  String dustPack(int dust);

  /// No description provided for @dustBonus.
  ///
  /// In tr, this message translates to:
  /// **'%{percent} avantajlı'**
  String dustBonus(int percent);

  /// No description provided for @removeAds.
  ///
  /// In tr, this message translates to:
  /// **'Reklamları kaldır'**
  String get removeAds;

  /// No description provided for @removeAdsBody.
  ///
  /// In tr, this message translates to:
  /// **'Bölüm aralarındaki reklamlar bir daha çıkmaz. Google hesabında kalır, yeni telefonda da geçerli.'**
  String get removeAdsBody;

  /// No description provided for @dustBought.
  ///
  /// In tr, this message translates to:
  /// **'{dust} yıldız tozu eklendi.'**
  String dustBought(int dust);

  /// No description provided for @storePending.
  ///
  /// In tr, this message translates to:
  /// **'Ödeme bekleniyor. Tamamlanınca kendiliğinden eklenecek.'**
  String get storePending;

  /// No description provided for @storeFailed.
  ///
  /// In tr, this message translates to:
  /// **'Satın alma tamamlanamadı. Tekrar dene.'**
  String get storeFailed;

  /// No description provided for @storeUnavailable.
  ///
  /// In tr, this message translates to:
  /// **'Satın alma şu an kullanılamıyor. Google Play Store\'un yüklü ve güncel olduğundan emin ol.'**
  String get storeUnavailable;

  /// No description provided for @dailyReminder.
  ///
  /// In tr, this message translates to:
  /// **'Günlük bildirim'**
  String get dailyReminder;

  /// No description provided for @reminderTitle.
  ///
  /// In tr, this message translates to:
  /// **'Yeni günlük bulmaca hazır'**
  String get reminderTitle;

  /// No description provided for @reminderBody.
  ///
  /// In tr, this message translates to:
  /// **'Bugünün bulmacası seni bekliyor.'**
  String get reminderBody;

  /// No description provided for @reminderBodyStreak.
  ///
  /// In tr, this message translates to:
  /// **'{count} günlük serini sürdür!'**
  String reminderBodyStreak(int count);

  /// No description provided for @reminderAskTitle.
  ///
  /// In tr, this message translates to:
  /// **'Yarın haber verelim mi?'**
  String get reminderAskTitle;

  /// No description provided for @reminderAskBody.
  ///
  /// In tr, this message translates to:
  /// **'Yeni günlük bulmaca hazır olunca bir bildirim gönderelim. Ayarlardan istediğin zaman kapatabilirsin.'**
  String get reminderAskBody;

  /// No description provided for @reminderAskYes.
  ///
  /// In tr, this message translates to:
  /// **'Evet, haber ver'**
  String get reminderAskYes;

  /// No description provided for @reminderAskNo.
  ///
  /// In tr, this message translates to:
  /// **'Şimdi değil'**
  String get reminderAskNo;

  /// No description provided for @reminderDenied.
  ///
  /// In tr, this message translates to:
  /// **'Bildirim izni kapalı. Telefonun ayarlarından açabilirsin.'**
  String get reminderDenied;

  /// No description provided for @cloudSaveTitle.
  ///
  /// In tr, this message translates to:
  /// **'Bulut kaydı bulundu'**
  String get cloudSaveTitle;

  /// No description provided for @cloudSaveBody.
  ///
  /// In tr, this message translates to:
  /// **'Bu Google Play hesabında başka bir ilerleme kayıtlı. Hangisiyle devam edilsin? Seçilmeyen silinir.'**
  String get cloudSaveBody;

  /// No description provided for @cloudSaveCloud.
  ///
  /// In tr, this message translates to:
  /// **'Bulutta: Bölüm {level} · {dust} yıldız tozu'**
  String cloudSaveCloud(int level, int dust);

  /// No description provided for @cloudSavePhone.
  ///
  /// In tr, this message translates to:
  /// **'Bu telefonda: Bölüm {level} · {dust} yıldız tozu'**
  String cloudSavePhone(int level, int dust);

  /// No description provided for @cloudSaveUseCloud.
  ///
  /// In tr, this message translates to:
  /// **'Buluttaki'**
  String get cloudSaveUseCloud;

  /// No description provided for @cloudSaveUsePhone.
  ///
  /// In tr, this message translates to:
  /// **'Bu telefondaki'**
  String get cloudSaveUsePhone;

  /// No description provided for @cloudSaveRestored.
  ///
  /// In tr, this message translates to:
  /// **'Bulut kaydı yüklendi: Bölüm {level}.'**
  String cloudSaveRestored(int level);

  /// No description provided for @deleteAccount.
  ///
  /// In tr, this message translates to:
  /// **'Hesabımı sil'**
  String get deleteAccount;

  /// No description provided for @deleteAccountTitle.
  ///
  /// In tr, this message translates to:
  /// **'Hesap silinsin mi?'**
  String get deleteAccountTitle;

  /// No description provided for @deleteAccountBody.
  ///
  /// In tr, this message translates to:
  /// **'Profil adın, serin, bulut kaydın ve sıralamadaki satırların silinir. Bölüm ilerlemen ve yıldız tozun bu telefonda kalır. Bu geri alınamaz.'**
  String get deleteAccountBody;

  /// No description provided for @deleteAccountDone.
  ///
  /// In tr, this message translates to:
  /// **'Hesabın silindi.'**
  String get deleteAccountDone;

  /// No description provided for @delete.
  ///
  /// In tr, this message translates to:
  /// **'Sil'**
  String get delete;

  /// No description provided for @dailyServerError.
  ///
  /// In tr, this message translates to:
  /// **'Sunucuda bir sorun oldu ({code}). Biraz sonra tekrar dene.'**
  String dailyServerError(String code);
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
    'af',
    'am',
    'ar',
    'az',
    'be',
    'bg',
    'bn',
    'bs',
    'ca',
    'cs',
    'cy',
    'da',
    'de',
    'el',
    'en',
    'es',
    'et',
    'eu',
    'fa',
    'fi',
    'fil',
    'fr',
    'ga',
    'gl',
    'gu',
    'ha',
    'he',
    'hi',
    'hr',
    'hu',
    'hy',
    'id',
    'ig',
    'is',
    'it',
    'ja',
    'jv',
    'ka',
    'kk',
    'km',
    'kn',
    'ko',
    'ky',
    'lo',
    'lt',
    'lv',
    'mk',
    'ml',
    'mn',
    'mr',
    'ms',
    'mt',
    'my',
    'nb',
    'ne',
    'nl',
    'pa',
    'pl',
    'ps',
    'pt',
    'ro',
    'ru',
    'si',
    'sk',
    'sl',
    'so',
    'sq',
    'sr',
    'sv',
    'sw',
    'ta',
    'te',
    'th',
    'tk',
    'tr',
    'uk',
    'ur',
    'uz',
    'vi',
    'xh',
    'yo',
    'zh',
    'zu',
  ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when language+script codes are specified.
  switch (locale.languageCode) {
    case 'zh':
      {
        switch (locale.scriptCode) {
          case 'Hant':
            return AppLocalizationsZhHant();
        }
        break;
      }
  }

  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'af':
      return AppLocalizationsAf();
    case 'am':
      return AppLocalizationsAm();
    case 'ar':
      return AppLocalizationsAr();
    case 'az':
      return AppLocalizationsAz();
    case 'be':
      return AppLocalizationsBe();
    case 'bg':
      return AppLocalizationsBg();
    case 'bn':
      return AppLocalizationsBn();
    case 'bs':
      return AppLocalizationsBs();
    case 'ca':
      return AppLocalizationsCa();
    case 'cs':
      return AppLocalizationsCs();
    case 'cy':
      return AppLocalizationsCy();
    case 'da':
      return AppLocalizationsDa();
    case 'de':
      return AppLocalizationsDe();
    case 'el':
      return AppLocalizationsEl();
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'et':
      return AppLocalizationsEt();
    case 'eu':
      return AppLocalizationsEu();
    case 'fa':
      return AppLocalizationsFa();
    case 'fi':
      return AppLocalizationsFi();
    case 'fil':
      return AppLocalizationsFil();
    case 'fr':
      return AppLocalizationsFr();
    case 'ga':
      return AppLocalizationsGa();
    case 'gl':
      return AppLocalizationsGl();
    case 'gu':
      return AppLocalizationsGu();
    case 'ha':
      return AppLocalizationsHa();
    case 'he':
      return AppLocalizationsHe();
    case 'hi':
      return AppLocalizationsHi();
    case 'hr':
      return AppLocalizationsHr();
    case 'hu':
      return AppLocalizationsHu();
    case 'hy':
      return AppLocalizationsHy();
    case 'id':
      return AppLocalizationsId();
    case 'ig':
      return AppLocalizationsIg();
    case 'is':
      return AppLocalizationsIs();
    case 'it':
      return AppLocalizationsIt();
    case 'ja':
      return AppLocalizationsJa();
    case 'jv':
      return AppLocalizationsJv();
    case 'ka':
      return AppLocalizationsKa();
    case 'kk':
      return AppLocalizationsKk();
    case 'km':
      return AppLocalizationsKm();
    case 'kn':
      return AppLocalizationsKn();
    case 'ko':
      return AppLocalizationsKo();
    case 'ky':
      return AppLocalizationsKy();
    case 'lo':
      return AppLocalizationsLo();
    case 'lt':
      return AppLocalizationsLt();
    case 'lv':
      return AppLocalizationsLv();
    case 'mk':
      return AppLocalizationsMk();
    case 'ml':
      return AppLocalizationsMl();
    case 'mn':
      return AppLocalizationsMn();
    case 'mr':
      return AppLocalizationsMr();
    case 'ms':
      return AppLocalizationsMs();
    case 'mt':
      return AppLocalizationsMt();
    case 'my':
      return AppLocalizationsMy();
    case 'nb':
      return AppLocalizationsNb();
    case 'ne':
      return AppLocalizationsNe();
    case 'nl':
      return AppLocalizationsNl();
    case 'pa':
      return AppLocalizationsPa();
    case 'pl':
      return AppLocalizationsPl();
    case 'ps':
      return AppLocalizationsPs();
    case 'pt':
      return AppLocalizationsPt();
    case 'ro':
      return AppLocalizationsRo();
    case 'ru':
      return AppLocalizationsRu();
    case 'si':
      return AppLocalizationsSi();
    case 'sk':
      return AppLocalizationsSk();
    case 'sl':
      return AppLocalizationsSl();
    case 'so':
      return AppLocalizationsSo();
    case 'sq':
      return AppLocalizationsSq();
    case 'sr':
      return AppLocalizationsSr();
    case 'sv':
      return AppLocalizationsSv();
    case 'sw':
      return AppLocalizationsSw();
    case 'ta':
      return AppLocalizationsTa();
    case 'te':
      return AppLocalizationsTe();
    case 'th':
      return AppLocalizationsTh();
    case 'tk':
      return AppLocalizationsTk();
    case 'tr':
      return AppLocalizationsTr();
    case 'uk':
      return AppLocalizationsUk();
    case 'ur':
      return AppLocalizationsUr();
    case 'uz':
      return AppLocalizationsUz();
    case 'vi':
      return AppLocalizationsVi();
    case 'xh':
      return AppLocalizationsXh();
    case 'yo':
      return AppLocalizationsYo();
    case 'zh':
      return AppLocalizationsZh();
    case 'zu':
      return AppLocalizationsZu();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
