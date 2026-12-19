// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Vietnamese (`vi`).
class AppLocalizationsVi extends AppLocalizations {
  AppLocalizationsVi([String locale = 'vi']) : super(locale);

  @override
  String get subtitle => 'Câu đố logic với sao và trăng';

  @override
  String get play => 'Chơi';

  @override
  String get continueGame => 'Tiếp tục';

  @override
  String get howToPlay => 'Cách chơi';

  @override
  String get ok => 'OK';

  @override
  String get back => 'Quay lại';

  @override
  String level(int n) {
    return 'Màn $n';
  }

  @override
  String playLevel(int n) {
    return 'Chơi · Màn $n';
  }

  @override
  String continueLevel(int n) {
    return 'Tiếp tục · Màn $n';
  }

  @override
  String get levels => 'Các màn';

  @override
  String get levelNotSolved => 'Chưa giải';

  @override
  String get levelNoRecord =>
      'Màn này chưa có kỷ lục. Hãy giải lại để thấy kỷ lục ở đây.';

  @override
  String get recordTime => 'Thời gian tốt nhất';

  @override
  String get recordMoves => 'Ít nước đi nhất';

  @override
  String get recordNoHints => 'Không gợi ý';

  @override
  String get yes => 'Có';

  @override
  String get no => 'Không';

  @override
  String get cancel => 'Hủy';

  @override
  String get abandonTitle => 'Màn chưa xong';

  @override
  String abandonBody(int unfinished, int next) {
    return 'Màn $unfinished chưa xong. Bỏ màn này và mở màn $next? Tiến trình của màn chưa xong sẽ bị mất.';
  }

  @override
  String get challenge => 'Thử thách ✦';

  @override
  String get challengeBody =>
      'Màn này cần suy nghĩ thêm một chút: có thể bạn phải nhìn cả một hàng hoặc một cột cùng lúc.';

  @override
  String get time => 'Thời gian';

  @override
  String get moves => 'Nước đi';

  @override
  String get levelLabel => 'Màn';

  @override
  String get hints => 'Gợi ý';

  @override
  String get winTitle => 'Đã giải xong câu đố';

  @override
  String get nextLevel => 'Màn tiếp theo';

  @override
  String get mainMenu => 'Menu chính';

  @override
  String get hint => 'Gợi ý';

  @override
  String get hintTitle => 'Gợi ý';

  @override
  String get hintMistakeTitle => 'Có lỗi sai';

  @override
  String get applyHint => 'Đặt';

  @override
  String get clearCell => 'Xóa';

  @override
  String get close => 'Đóng';

  @override
  String get undo => 'Hoàn tác';

  @override
  String get restart => 'Chơi lại';

  @override
  String get rewind => 'Không lỗi';

  @override
  String get dust => 'Bụi sao';

  @override
  String get token => 'Lượt';

  @override
  String get free => 'Miễn phí';

  @override
  String get shop => 'Cửa hàng';

  @override
  String get shopThemes => 'Chủ đề';

  @override
  String get shopStars => 'Sao';

  @override
  String get shopMoons => 'Trăng';

  @override
  String get shopColors => 'Màu sắc';

  @override
  String get helpers => 'Trợ giúp';

  @override
  String helperName(String helper) {
    String _temp0 = intl.Intl.selectLogic(helper, {
      'hint': 'Gợi ý',
      'undo': 'Hoàn tác',
      'other': 'Không lỗi',
    });
    return '$_temp0';
  }

  @override
  String helperDescription(String helper) {
    String _temp0 = intl.Intl.selectLogic(helper, {
      'hint': 'Cho thấy bước tiếp theo và lý do; nếu bảng có lỗi, chỉ lỗi đó trước.',
      'undo': 'Hoàn tác nước đi cuối cùng của bạn.',
      'other':
          'Đưa bảng về lần cuối hoàn toàn đúng và hoàn tác các nước đi sau đó.',
    });
    return '$_temp0';
  }

  @override
  String ownedCount(int n) {
    return 'Bạn có: $n';
  }

  @override
  String get all => 'Tất cả';

  @override
  String get confirmPurchase => 'Mua';

  @override
  String buyHelpers(int count, String name, int price) {
    return 'Mua · $count × $name · $price bụi';
  }

  @override
  String confirmHelpers(int count, String name, int price) {
    return '$count × $name với giá $price bụi sao. Xác nhận?';
  }

  @override
  String helpersBought(int count, String name) {
    return 'Đã thêm $count × $name.';
  }

  @override
  String get colorFor => 'Màu:';

  @override
  String get forStars => 'Sao';

  @override
  String get forMoons => 'Trăng';

  @override
  String get usedOnStars => 'cho sao';

  @override
  String get usedOnMoons => 'cho trăng';

  @override
  String usedOn(String where) {
    return 'Đang dùng $where';
  }

  @override
  String colorTaken(String where) {
    String _temp0 = intl.Intl.selectLogic(where, {
      'moons': 'trăng',
      'other': 'sao',
    });
    return 'Màu này đang dùng cho $_temp0. Sao và trăng không thể cùng màu.';
  }

  @override
  String get inventory => 'Kho đồ';

  @override
  String get inUse => 'Đang dùng';

  @override
  String get owned => 'Đã có';

  @override
  String get use => 'Dùng';

  @override
  String buyFor(int price) {
    return 'Mua · $price bụi sao';
  }

  @override
  String get bought => 'Đã mua và đang dùng.';

  @override
  String appearance(
    String theme,
    String star,
    String starColor,
    String moon,
    String moonColor,
  ) {
    return 'Giao diện: $theme · $star ($starColor) · $moon ($moonColor)';
  }

  @override
  String themeName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'night': 'Đêm',
      'sunset': 'Hoàng hôn',
      'ocean': 'Đại dương',
      'forest': 'Rừng',
      'lavender': 'Oải hương',
      'aurora': 'Cực quang',
      'desert': 'Sa mạc',
      'glacier': 'Sông băng',
      'nebula': 'Thiên hà',
      'coral': 'Rạn san hô',
      'midnight': 'Nửa đêm',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String starName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'solar': 'Mặt trời',
      'nova': 'Lấp lánh',
      'polar': 'Sao Bắc Cực',
      'vega': 'Chức Nữ',
      'halo': 'Vầng hào quang',
      'aurora': 'Rạng đông',
      'comet': 'Sao chổi',
      'zenith': 'Thiên đỉnh',
      'ember': 'Than hồng',
      'astra': 'Astra',
      'lyra': 'Đàn lia',
      'sirius': 'Thiên Lang',
      'dawn': 'Bình minh',
      'pulse': 'Nhịp đập',
      'prism': 'Lăng kính',
      'cosmos': 'Vũ trụ',
      'flare': 'Ngọn lửa',
      'arctic': 'Băng giá',
      'lotus': 'Hoa sen',
      'ion': 'Ion',
      'crown': 'Vương miện',
      'echo': 'Tiếng vang',
      'orbit': 'Quỹ đạo',
      'radiant': 'Rực rỡ',
      'solstice': 'Chí điểm',
      'mirage': 'Ảo ảnh',
      'nebula': 'Tinh vân',
      'photon': 'Photon',
      'celeste': 'Bầu trời',
      'equinox': 'Phân điểm',
      'lumen': 'Ánh sáng',
      'quasar': 'Chuẩn tinh',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String moonName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'luna': 'Trăng khuyết',
      'dusk': 'Chạng vạng',
      'eclipse': 'Nguyệt thực',
      'tide': 'Thủy triều',
      'selene': 'Trăng tròn',
      'noctis': 'Bóng tối',
      'crescent': 'Miệng núi lửa',
      'velvet': 'Nhung',
      'indigo': 'Xanh đêm',
      'twilight': 'Chiều tà',
      'dream': 'Giấc mơ',
      'misty': 'Sương mù',
      'opal': 'Opal',
      'bluehour': 'Giờ xanh',
      'iris': 'Diên vĩ',
      'astral': 'Đầy sao',
      'rosemoon': 'Trăng hồng',
      'coral': 'San hô',
      'blush': 'Ửng hồng',
      'amethyst': 'Thạch anh tím',
      'lavender': 'Cẩm thạch',
      'marine': 'Biển',
      'lagoon': 'Vịnh nhỏ',
      'mint': 'Gió nhẹ',
      'jade': 'Ngọc bích',
      'pearl': 'Ngọc trai',
      'frost': 'Sương giá',
      'silver': 'Bạc',
      'cloud': 'Bông gòn',
      'moonstone': 'Đá mặt trăng',
      'horizon': 'Chân trời',
      'aether': 'Ê-te',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String colorName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'cf2c94c': 'Vàng kim',
      'cb692f6': 'Tím',
      'cfde047': 'Chanh',
      'cfbbf24': 'Hướng dương',
      'cf59e0b': 'Hổ phách',
      'cd97706': 'Mật ong',
      'cfdba74': 'Đào',
      'cfb923c': 'Quýt',
      'cf97316': 'Cam',
      'cff8a5b': 'Cá hồi',
      'cfb7185': 'Hoa hồng',
      'cfda4af': 'Hồng phấn',
      'cf472b6': 'Hồng',
      'cf0abfc': 'Phong lan',
      'ce879f9': 'Hồng tím',
      'cd8b4fe': 'Tử đinh hương',
      'cc084fc': 'Thạch anh tím',
      'ca78bfa': 'Violet',
      'c8b5cf6': 'Nho',
      'ca5b4fc': 'Mây',
      'c818cf8': 'Dừa cạn',
      'c7c83fd': 'Diên vĩ',
      'c6366f1': 'Chàm',
      'c93c5fd': 'Xanh băng',
      'c60a5fa': 'Xanh da trời',
      'c38bdf8': 'Biển',
      'c0ea5e9': 'Lam ngọc',
      'c67e8f9': 'Ngọc biển',
      'c22d3ee': 'Ngọc lam',
      'c5eead4': 'Xanh nước',
      'c2dd4bf': 'Đầm phá',
      'c14b8a6': 'Xanh mòng két',
      'c6ee7b7': 'Bạc hà',
      'c86efac': 'Mầm non',
      'ca3e635': 'Chanh xanh',
      'cbef264': 'Hạt dẻ cười',
      'cd9f99d': 'Xanh trà',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String get watchAdDouble => '2x bụi sao · Xem quảng cáo';

  @override
  String dustAdOffer(int dust) {
    return 'Xem quảng cáo +$dust';
  }

  @override
  String dustEarned(int dust) {
    return 'Bạn nhận được +$dust bụi sao.';
  }

  @override
  String rewardDoubled(int dust) {
    return 'Phần thưởng gấp đôi: +$dust bụi sao.';
  }

  @override
  String get adUnavailable =>
      'Hiện không tải được quảng cáo. Hãy thử lại sau ít phút.';

  @override
  String get privacyOptions => 'Tùy chọn quyền riêng tư';

  @override
  String get notEnoughDust =>
      'Bạn không đủ bụi sao. Hãy giải các màn để kiếm thêm.';

  @override
  String get noMistakes => 'Không có lỗi, bảng của bạn đang đúng hướng.';

  @override
  String get alreadyChecked =>
      'Bạn đã kiểm tra bảng này rồi. Hãy đi một nước mới trước.';

  @override
  String dustBalance(int dust, int hintTokens, int undoTokens) {
    return '$dust bụi sao · Gợi ý: $hintTokens · Hoàn tác: $undoTokens';
  }

  @override
  String rewardTokens(int hints, int undos) {
    return 'Gợi ý +$hints, Hoàn tác +$undos';
  }

  @override
  String get settings => 'Cài đặt';

  @override
  String get sfxVolume => 'Hiệu ứng âm thanh';

  @override
  String get darkTheme => 'Giao diện tối';

  @override
  String get vibration => 'Rung';

  @override
  String get language => 'Ngôn ngữ';

  @override
  String get languageSoon => 'Sắp có';

  @override
  String get backToMenu => 'Về menu chính';

  @override
  String versionLabel(String version) {
    return 'Celestial Grid · Phiên bản $version';
  }

  @override
  String get tutorial => 'Hướng dẫn';

  @override
  String get openTutorial => 'Mở hướng dẫn';

  @override
  String get skip => 'Bỏ qua';

  @override
  String get start => 'Bắt đầu';

  @override
  String get tutorialWrong => 'Chưa đúng, chạm thêm một lần nữa.';

  @override
  String get tutorialWell => 'Tuyệt vời!';

  @override
  String tutorialProgress(int step, int total) {
    return '$step / $total';
  }

  @override
  String tutorialTitle(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'tap': 'Chạm để đặt',
      'pair': 'Tối đa hai ô cạnh nhau',
      'lineFull': 'Nửa sao, nửa trăng',
      'constraint': 'Dấu = và ×',
      'other': 'Bạn đã sẵn sàng!',
    });
    return '$_temp0';
  }

  @override
  String tutorialBody(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'tap': 'Mỗi lần chạm vào ô sẽ đổi nó: trống → sao → trăng. Hãy đặt một ngôi sao vào ô đang sáng.',
      'pair': 'Trong một hàng hay một cột không được có ba ký hiệu giống nhau đứng liền. Khi bí, Gợi ý sẽ giúp bạn: nhấn nút Gợi ý bên dưới.',
      'lineFull': 'Mỗi hàng và cột có 3 sao và 3 trăng. Hàng này bị đặt nhầm một mặt trăng thứ tư. Hoàn tác sẽ hủy nước đi cuối của bạn: nhấn nút Hoàn tác.',
      'constraint': 'Các ô nối bằng = thì giống nhau, nối bằng × thì khác nhau. Hai nước đi cuối của bạn có lỗi. Không lỗi đưa bảng về lần cuối hoàn toàn đúng: nhấn nút Không lỗi.',
      'other': 'Mọi câu đố đều giải được chỉ bằng logic, không cần đoán. Gợi ý, Hoàn tác và Không lỗi luôn ở bên bạn trong mỗi màn. Chúc bạn chơi vui!',
    });
    return '$_temp0';
  }

  @override
  String tutorialAfterHelper(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'pair': 'Gợi ý cho thấy bước tiếp theo và lý do: không thể đặt mặt trăng thứ ba cạnh hai mặt trăng đã đánh dấu. Hãy đặt một ngôi sao vào ô đang sáng.',
      'lineFull': 'Mặt trăng đã được hoàn tác. Hàng này đã có 3 trăng; ô cuối cùng là gì?',
      'constraint': 'Các nước đi sai đã được hoàn tác. Ô bên cạnh là trăng và giữa chúng có dấu =; ô đang sáng là gì?',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get helpersAndRewards => 'Trợ giúp và phần thưởng';

  @override
  String helperRuleFree(int hints, int undos) {
    return 'Mỗi màn bạn có miễn phí: gợi ý $hints, hoàn tác $undos.';
  }

  @override
  String helperRuleMilestone(int every, int hints, int undos) {
    return 'Cứ mỗi $every màn, lần giải đầu tiên cho bạn gợi ý +$hints và hoàn tác +$undos.';
  }

  @override
  String helperRulePrices(int hint, int undo, int rewind) {
    return 'Khi hết lượt miễn phí và lượt đã tích, trợ giúp sẽ tốn bụi sao: gợi ý $hint, hoàn tác $undo, Không lỗi $rewind. Bạn cũng có thể mua trước ở mục Trợ giúp trong cửa hàng.';
  }

  @override
  String get helperRuleCheck =>
      'Không lỗi không kiểm tra cùng một bảng hai lần; hãy đi một nước mới trước khi dùng lại.';

  @override
  String helperRuleRewards(int reward, int bonus, int multiplier) {
    return 'Giải một màn mới lần đầu được $reward bụi sao, không dùng gợi ý được thêm +$bonus. Màn thử thách cho gấp $multiplier lần.';
  }

  @override
  String get statsTitle => 'Thống kê';

  @override
  String get statSolved => 'Đã giải';

  @override
  String get statBest => 'Thời gian tốt nhất';

  @override
  String get statAverage => 'Trung bình';

  @override
  String get statNoHints => 'Giải không gợi ý';

  @override
  String get statLevel => 'Màn hiện tại';

  @override
  String get statTotal => 'Tổng thời gian';

  @override
  String get statHintsUsed => 'Gợi ý đã dùng';

  @override
  String get statFewestMoves => 'Ít nước đi nhất';

  @override
  String get statAverageMoves => 'Số nước trung bình';

  @override
  String valueWithLevel(String value, int level) {
    return '$value (M$level)';
  }

  @override
  String get newRecord => 'Kỷ lục mới!';

  @override
  String get record => 'Kỷ lục';

  @override
  String get statsEmpty =>
      'Chưa có màn nào được giải. Thống kê của bạn sẽ hiện ở đây sau màn đầu tiên.';

  @override
  String get rule1 =>
      'Đặt một ngôi sao hoặc một mặt trăng vào mỗi ô. Mỗi lần chạm sẽ đổi ô: trống → sao → trăng → trống.';

  @override
  String get rule2 =>
      'Trong một hàng hay cột, tối đa hai ký hiệu giống nhau được đứng liền nhau.';

  @override
  String get rule3 => 'Mỗi hàng và cột có 3 sao và 3 trăng.';

  @override
  String get rule4 =>
      'Các ô nối bằng = phải giống nhau, nối bằng × phải khác nhau.';

  @override
  String get rule5 =>
      'Mọi câu đố đều giải được chỉ bằng logic, không cần đoán. Khi bí, Gợi ý sẽ cho bạn bước tiếp theo và lý do.';

  @override
  String get hintThreeInARow =>
      'Ba ký hiệu giống nhau không được đứng liền nhau. Hãy đổi một trong các ô được đánh dấu.';

  @override
  String hintTooManyInLine(String line) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'Hàng',
      'other': 'Cột',
    });
    return 'Mỗi hàng và cột phải có 3 sao và 3 trăng. $_temp0 được đánh dấu có quá nhiều ký hiệu này.';
  }

  @override
  String get hintSameBroken => 'Các ô nối bằng = phải có cùng ký hiệu.';

  @override
  String get hintDifferentBroken =>
      'Các ô nối bằng × phải có ký hiệu khác nhau.';

  @override
  String get hintWrongCell =>
      'Ô được đánh dấu bị sai. Hiện không có luật nào bị vi phạm, nhưng với ký hiệu này câu đố không thể giải được. Hãy xóa ô đó.';

  @override
  String hintReveal(String symbol) {
    String _temp0 = intl.Intl.selectLogic(symbol, {
      'star': 'sao',
      'other': 'trăng',
    });
    return 'Ô được đánh dấu phải là $_temp0.';
  }

  @override
  String hintPair(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'sao',
      'other': 'trăng',
    });
    String _temp1 = intl.Intl.selectLogic(other, {
      'star': 'sao',
      'other': 'trăng',
    });
    String _temp2 = intl.Intl.selectLogic(symbol, {
      'star': 'sao',
      'other': 'trăng',
    });
    return 'Có hai $_temp0 đứng cạnh nhau. Không được có ba $_temp1 liền nhau, nên ô được đánh dấu phải là $_temp2.';
  }

  @override
  String hintSandwich(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'sao',
      'other': 'trăng',
    });
    String _temp1 = intl.Intl.selectLogic(other, {
      'star': 'sao',
      'other': 'trăng',
    });
    String _temp2 = intl.Intl.selectLogic(symbol, {
      'star': 'sao',
      'other': 'trăng',
    });
    return 'Giữa hai $_temp0 chỉ có một ô trống. Đặt thêm $_temp1 vào đó sẽ thành ba liền nhau, nên ô được đánh dấu phải là $_temp2.';
  }

  @override
  String hintConstraintSame(String symbol) {
    String _temp0 = intl.Intl.selectLogic(symbol, {
      'star': 'sao',
      'other': 'trăng',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'sao',
      'other': 'trăng',
    });
    return 'Dấu = nghĩa là hai ô giống nhau. Ô bên cạnh là $_temp0, nên ô được đánh dấu cũng phải là $_temp1.';
  }

  @override
  String hintConstraintDifferent(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'sao',
      'other': 'trăng',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'sao',
      'other': 'trăng',
    });
    return 'Dấu × nghĩa là hai ô khác nhau. Ô bên cạnh là $_temp0, nên ô được đánh dấu phải là $_temp1.';
  }

  @override
  String hintLineFull(String line, String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'Hàng',
      'other': 'Cột',
    });
    String _temp1 = intl.Intl.selectLogic(other, {
      'star': 'sao',
      'other': 'trăng',
    });
    String _temp2 = intl.Intl.selectLogic(symbol, {
      'star': 'sao',
      'other': 'trăng',
    });
    return '$_temp0 này đã có 3 $_temp1. Các ô còn lại phải là $_temp2.';
  }

  @override
  String hintLineAnalysis(String line, String symbol) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'hàng',
      'other': 'cột',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'sao',
      'other': 'trăng',
    });
    String _temp2 = intl.Intl.selectLogic(line, {
      'row': 'hàng',
      'other': 'cột',
    });
    return 'Mọi cách điền $_temp0 này theo luật đều đặt $_temp1 vào ô được đánh dấu. Hãy xem các ô trống và các dấu trong $_temp2 cùng lúc.';
  }

  @override
  String get daily => 'Câu đố hằng ngày';

  @override
  String dailyWithDifficulty(String difficulty) {
    return 'Câu đố hằng ngày · $difficulty';
  }

  @override
  String get continueDaily => 'Tiếp tục câu đố hằng ngày';

  @override
  String todaysRanking(int rank) {
    return 'Hạng hôm nay · #$rank';
  }

  @override
  String nextDailyIn(String time) {
    return 'Câu đố mới sau $time';
  }

  @override
  String hoursMinutes(int hours, int minutes) {
    return '$hours giờ $minutes phút';
  }

  @override
  String get difficultyEasy => 'Dễ';

  @override
  String get difficultyMedium => 'Trung bình';

  @override
  String get difficultyHard => 'Khó';

  @override
  String get dailyLabel => 'Hằng ngày';

  @override
  String get dailyStartBody =>
      'Chỉ lần thử đầu tiên được tính. Đồng hồ dừng khi bạn rời khỏi câu đố.';

  @override
  String dailyHelpers(int hints, int undos) {
    return 'Trợ giúp trong câu đố này: Gợi ý ×$hints, Hoàn tác ×$undos. Không có Không lỗi.';
  }

  @override
  String get dailyStart => 'Bắt đầu';

  @override
  String get dailyOfflineTitle => 'Không có Internet';

  @override
  String get dailyOfflineBody =>
      'Câu đố hằng ngày cần kết nối Internet. Hãy thử lại khi bạn có mạng.';

  @override
  String get dailyNotReady =>
      'Câu đố hôm nay chưa sẵn sàng. Hãy thử lại sau một chút.';

  @override
  String get dailyClosed =>
      'Câu đố của ngày này đã đóng. Câu đố tiếp theo bắt đầu lúc 00:00 UTC.';

  @override
  String get dailyFailed => 'Đã có lỗi xảy ra. Hãy thử lại sau một chút.';

  @override
  String get dailyHelperUsedUp =>
      'Bạn đã dùng hết trợ giúp này cho câu đố hôm nay.';

  @override
  String get profileNameTitle => 'Tên hồ sơ';

  @override
  String profileNameBody(int min, int max) {
    return 'Người khác sẽ thấy tên này trên bảng xếp hạng. $min–$max chữ cái hoặc chữ số, giữa các từ chỉ một dấu cách.';
  }

  @override
  String get profileNameHint => 'Tên của bạn';

  @override
  String get profileNameInvalid => 'Tên này không đúng quy tắc.';

  @override
  String get save => 'Lưu';

  @override
  String get dailySending => 'Đang gửi kết quả…';

  @override
  String get dailySendFailed =>
      'Không gửi được kết quả. Kết quả sẽ được gửi khi bạn có mạng.';

  @override
  String get retry => 'Thử lại';

  @override
  String dailyYourRank(int rank, int players) {
    return 'Hạng của bạn: $rank / $players';
  }

  @override
  String get leaderboard => 'Bảng xếp hạng';

  @override
  String get leaderboardToday => 'Hôm nay';

  @override
  String get leaderboardYesterday => 'Hôm qua';

  @override
  String get leaderboardNote => 'Ngày mới bắt đầu lúc 00:00 UTC';

  @override
  String get leaderboardEmpty => 'Chưa có ai giải được.';

  @override
  String get leaderboardNotPlayed => 'Bạn chưa giải câu đố của ngày này.';

  @override
  String leaderboardPrizes(int first, int second, int third) {
    return 'Phần thưởng cho top 3: $first / $second / $third bụi sao';
  }

  @override
  String get streakTitle => 'Chuỗi ngày';

  @override
  String streakDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n ngày',
    );
    return '$_temp0';
  }

  @override
  String streakFreezes(int have, int max) {
    return 'Đóng băng: $have / $max';
  }

  @override
  String streakRules(int week, int bonus) {
    return 'Giải câu đố hằng ngày mỗi ngày để kéo dài chuỗi. Đóng băng giữ lại một ngày bị lỡ nhưng không cộng vào chuỗi. Cứ mỗi $week ngày bạn nhận +$bonus bụi sao.';
  }

  @override
  String streakFreezeRefill(int solves) {
    return 'Giải thêm $solves câu đố hằng ngày để nhận một lượt đóng băng.';
  }

  @override
  String get streakFreezeFull =>
      'Lượt đóng băng của bạn đã đầy. Khi bạn dùng một lượt, lượt mới sẽ bắt đầu tích lũy.';

  @override
  String get prizeTitle => 'Chúc mừng!';

  @override
  String prizeBody(int rank, int dust) {
    return 'Bạn đạt hạng #$rank trong câu đố hằng ngày hôm qua! +$dust bụi sao';
  }

  @override
  String get freezeName => 'Đóng băng chuỗi';

  @override
  String freezeInfo(int max) {
    return 'Giữ chuỗi hằng ngày khi bạn lỡ một ngày. Bạn có thể giữ tối đa $max.';
  }

  @override
  String get freezeBuy => 'Mua';

  @override
  String freezeConfirm(int price) {
    return 'Mua 1 đóng băng chuỗi với giá $price bụi sao?';
  }

  @override
  String get freezeBought => 'Đã mua đóng băng chuỗi.';

  @override
  String get profileName => 'Tên hồ sơ';

  @override
  String get change => 'Đổi';

  @override
  String freezeFull(int max) {
    return 'Bạn chỉ có thể giữ tối đa $max đóng băng.';
  }

  @override
  String get googlePlay => 'Google Play';

  @override
  String get linkGooglePlay => 'Liên kết';

  @override
  String get linkedGooglePlay => 'Đã liên kết';

  @override
  String get linkedGooglePlayDone =>
      'Hồ sơ của bạn đã liên kết với Google Play. Liên kết cả trên điện thoại mới để mang theo tên, chuỗi và tiến trình.';

  @override
  String get linkedGooglePlaySwitched =>
      'Đã chuyển sang hồ sơ của tài khoản Google Play này.';

  @override
  String get linkFailed => 'Không thể liên kết với Google Play. Hãy thử lại.';

  @override
  String get levelBoardSignIn =>
      'The level leaderboard works with your Google Play account. Link your profile to Google Play in the settings.';

  @override
  String get levelBoardNote =>
      'The highest levels solved, on Google Play Games';

  @override
  String get leaderboardLevels => 'Levels';

  @override
  String get noHelpersBadge => 'No helpers';

  @override
  String get dailyPlayedOnDevice =>
      'Today\'s daily puzzle was already played on this phone with another profile. A new one comes tomorrow.';

  @override
  String get unlinkTitle => 'Hủy liên kết Google Play?';

  @override
  String get unlinkBody =>
      'Tiến trình của bạn vẫn ở trên điện thoại này; bản lưu đám mây, tên và chuỗi vẫn ở tài khoản Google Play. Để đổi tài khoản, trước tiên hãy đổi tài khoản trong ứng dụng Play Games, rồi chạm lại Liên kết ở đây.';

  @override
  String get unlink => 'Hủy liên kết';

  @override
  String get unlinkDone => 'Đã hủy liên kết Google Play.';

  @override
  String get adFreeActive => 'Không quảng cáo';

  @override
  String get redeemCode => 'Đổi mã';

  @override
  String get redeemCodeBody =>
      'Nhập mã bạn nhận được. Mỗi mã chỉ dùng được một lần cho mỗi tài khoản.';

  @override
  String get redeem => 'Đổi';

  @override
  String get codeInvalid => 'Mã này không hợp lệ. Hãy kiểm tra các chữ cái.';

  @override
  String get codeAlreadyUsed => 'Bạn đã dùng mã này rồi.';

  @override
  String get codeUsedUp => 'Mã này đã hết lượt dùng.';

  @override
  String get codeExpired => 'Mã này đã hết hạn.';

  @override
  String get codeOffline => 'Đổi mã cần kết nối Internet.';

  @override
  String get codeRedeemed => 'Đã đổi mã';

  @override
  String codeRewardDust(int dust) {
    return '+$dust bụi sao';
  }

  @override
  String codeRewardTokens(int count, String name) {
    return '+$count × $name';
  }

  @override
  String get codeRewardAdFree => 'Đã gỡ quảng cáo';

  @override
  String codeRewardItem(String name) {
    return 'Mới: $name';
  }

  @override
  String get codeRewardNothingNew => 'Bạn đã có mọi thứ mà mã này tặng.';

  @override
  String get codeAdFreeLinkTip =>
      'Liên kết Google Play (Cài đặt) để chơi không quảng cáo cả trên điện thoại mới.';

  @override
  String get shopDust => 'Bụi sao';

  @override
  String dustPack(int dust) {
    final intl.NumberFormat dustNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String dustString = dustNumberFormat.format(dust);

    return '$dustString bụi sao';
  }

  @override
  String dustBonus(int percent) {
    return 'Thêm $percent%';
  }

  @override
  String get removeAds => 'Gỡ quảng cáo';

  @override
  String get removeAdsBody =>
      'Không còn quảng cáo giữa các màn. Gắn với tài khoản Google của bạn, cả trên điện thoại mới.';

  @override
  String dustBought(int dust) {
    final intl.NumberFormat dustNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String dustString = dustNumberFormat.format(dust);

    return 'Đã thêm $dustString bụi sao.';
  }

  @override
  String get storePending =>
      'Đang chờ thanh toán. Sẽ được thêm ngay khi hoàn tất.';

  @override
  String get storeFailed => 'Giao dịch mua không thành công. Hãy thử lại.';

  @override
  String get storeUnavailable =>
      'Hiện không thể mua hàng. Hãy đảm bảo Google Play Store đã được cài đặt và cập nhật.';

  @override
  String get dailyReminder => 'Nhắc nhở hằng ngày';

  @override
  String get reminderTitle => 'Câu đố hằng ngày mới đã sẵn sàng';

  @override
  String get reminderBody => 'Câu đố hôm nay đang chờ bạn.';

  @override
  String reminderBodyStreak(int count) {
    return 'Giữ vững chuỗi $count ngày của bạn!';
  }

  @override
  String get reminderAskTitle => 'Nhắc bạn vào ngày mai?';

  @override
  String get reminderAskBody =>
      'Chúng tôi có thể gửi thông báo khi câu đố hằng ngày tiếp theo sẵn sàng. Bạn có thể tắt trong Cài đặt bất cứ lúc nào.';

  @override
  String get reminderAskYes => 'Có, nhắc tôi';

  @override
  String get reminderAskNo => 'Để sau';

  @override
  String get reminderDenied =>
      'Thông báo của ứng dụng này đang tắt. Bạn có thể bật trong cài đặt điện thoại.';

  @override
  String get cloudSaveTitle => 'Đã tìm thấy bản lưu đám mây';

  @override
  String get cloudSaveBody =>
      'Tài khoản Google Play này có tiến trình khác đã lưu. Bạn muốn giữ bản nào? Bản còn lại sẽ bị thay thế.';

  @override
  String cloudSaveCloud(int level, int dust) {
    return 'Đám mây: Màn $level · $dust bụi sao';
  }

  @override
  String cloudSavePhone(int level, int dust) {
    return 'Điện thoại này: Màn $level · $dust bụi sao';
  }

  @override
  String get cloudSaveUseCloud => 'Đám mây';

  @override
  String get cloudSaveUsePhone => 'Điện thoại này';

  @override
  String cloudSaveRestored(int level) {
    return 'Đã tải bản lưu đám mây: Màn $level.';
  }

  @override
  String get deleteAccount => 'Xóa tài khoản của tôi';

  @override
  String get deleteAccountTitle => 'Xóa tài khoản của bạn?';

  @override
  String get deleteAccountBody =>
      'Tên hồ sơ, chuỗi, bản lưu đám mây và các dòng trên bảng xếp hạng của bạn sẽ bị xóa. Tiến trình các màn và bụi sao vẫn ở trên điện thoại này. Không thể hoàn tác.';

  @override
  String get deleteAccountDone => 'Tài khoản của bạn đã bị xóa.';

  @override
  String get delete => 'Xóa';

  @override
  String dailyServerError(String code) {
    return 'Máy chủ gặp sự cố ($code). Hãy thử lại sau một chút.';
  }
}
