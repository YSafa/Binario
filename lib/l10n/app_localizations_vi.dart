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
  String get daily => 'Daily puzzle';

  @override
  String dailyWithDifficulty(String difficulty) {
    return 'Daily puzzle · $difficulty';
  }

  @override
  String get continueDaily => 'Continue daily puzzle';

  @override
  String todaysRanking(int rank) {
    return 'Today\'s ranking · #$rank';
  }

  @override
  String nextDailyIn(String time) {
    return 'New puzzle in $time';
  }

  @override
  String hoursMinutes(int hours, int minutes) {
    return '$hours h $minutes min';
  }

  @override
  String get difficultyEasy => 'Easy';

  @override
  String get difficultyMedium => 'Medium';

  @override
  String get difficultyHard => 'Hard';

  @override
  String get dailyLabel => 'Daily';

  @override
  String get dailyStartBody =>
      'Only your first attempt counts. The clock stops while you are away from the puzzle.';

  @override
  String dailyHelpers(int hints, int undos) {
    return 'Helpers in this puzzle: Hint ×$hints, Undo ×$undos. No Flawless.';
  }

  @override
  String get dailyStart => 'Start';

  @override
  String get dailyOfflineTitle => 'No internet';

  @override
  String get dailyOfflineBody =>
      'The daily puzzle needs an internet connection. Try again once you are online.';

  @override
  String get dailyNotReady =>
      'Today\'s puzzle is not ready yet. Try again a little later.';

  @override
  String get dailyClosed =>
      'This day\'s puzzle is closed. The next one starts at 00:00 UTC.';

  @override
  String get dailyFailed => 'Something went wrong. Try again a little later.';

  @override
  String get dailyHelperUsedUp => 'This helper is used up for today\'s puzzle.';

  @override
  String get profileNameTitle => 'Profile name';

  @override
  String profileNameBody(int min, int max) {
    return 'Others see this name on the leaderboard. $min–$max letters or digits, with single spaces between words.';
  }

  @override
  String get profileNameHint => 'Your name';

  @override
  String get profileNameInvalid => 'This name does not fit the rules.';

  @override
  String get save => 'Save';

  @override
  String get dailySending => 'Sending your result…';

  @override
  String get dailySendFailed =>
      'Your result could not be sent. It will be sent once you are online.';

  @override
  String get retry => 'Try again';

  @override
  String dailyYourRank(int rank, int players) {
    return 'Your place: $rank of $players';
  }

  @override
  String get leaderboard => 'Leaderboard';

  @override
  String get leaderboardToday => 'Today';

  @override
  String get leaderboardYesterday => 'Yesterday';

  @override
  String get leaderboardNote => 'The day changes at 00:00 UTC';

  @override
  String get leaderboardEmpty => 'Nobody has solved it yet.';

  @override
  String get leaderboardNotPlayed => 'You did not solve this day\'s puzzle.';

  @override
  String leaderboardPrizes(int first, int second, int third) {
    return 'Prizes for the top 3: $first / $second / $third star dust';
  }

  @override
  String get streakTitle => 'Daily streak';

  @override
  String streakDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n days',
      one: '1 day',
    );
    return '$_temp0';
  }

  @override
  String streakFreezes(int have, int max) {
    return 'Freezes: $have / $max';
  }

  @override
  String streakRules(int week, int bonus) {
    return 'Solve the daily puzzle every day to grow your streak. A freeze saves a missed day but does not add to the streak. Every $week days you earn +$bonus star dust.';
  }

  @override
  String streakFreezeRefill(int solves) {
    return 'Solve $solves more daily puzzles to earn a freeze.';
  }

  @override
  String get streakFreezeFull =>
      'Your freezes are full. A new one starts building up once you use one.';

  @override
  String get prizeTitle => 'Congratulations!';

  @override
  String prizeBody(int rank, int dust) {
    return 'You placed #$rank in yesterday\'s daily puzzle! +$dust star dust';
  }

  @override
  String get freezeName => 'Streak freeze';

  @override
  String freezeInfo(int max) {
    return 'Keeps your daily streak when you miss a day. You can hold up to $max.';
  }

  @override
  String get freezeBuy => 'Buy';

  @override
  String freezeConfirm(int price) {
    return 'Buy 1 streak freeze for $price star dust?';
  }

  @override
  String get freezeBought => 'Streak freeze bought.';

  @override
  String get profileName => 'Profile name';

  @override
  String get change => 'Change';

  @override
  String freezeFull(int max) {
    return 'You can hold at most $max freezes.';
  }

  @override
  String get googlePlay => 'Google Play';

  @override
  String get linkGooglePlay => 'Link';

  @override
  String get linkedGooglePlay => 'Linked';

  @override
  String get linkedGooglePlayDone =>
      'Your profile is linked to Google Play. Link it on a new phone too and your name, streak and progress come along.';

  @override
  String get linkedGooglePlaySwitched =>
      'Switched to the profile of this Google Play account.';

  @override
  String get linkFailed => 'Could not link to Google Play. Try again.';

  @override
  String get unlinkTitle => 'Unlink Google Play?';

  @override
  String get unlinkBody =>
      'Your progress stays on this phone; your cloud save, name and streak stay with the Google Play account. To switch accounts, change the account in the Play Games app first, then tap Link here again.';

  @override
  String get unlink => 'Unlink';

  @override
  String get unlinkDone => 'Google Play is unlinked.';

  @override
  String get adFreeActive => 'Ad-free';

  @override
  String get redeemCode => 'Redeem a code';

  @override
  String get redeemCodeBody =>
      'Type the code you were given. Each code works once per account.';

  @override
  String get redeem => 'Redeem';

  @override
  String get codeInvalid => 'This code is not valid. Check the letters.';

  @override
  String get codeAlreadyUsed => 'You already used this code.';

  @override
  String get codeUsedUp => 'This code has been used up.';

  @override
  String get codeExpired => 'This code has expired.';

  @override
  String get codeOffline => 'Redeeming a code needs an internet connection.';

  @override
  String get codeRedeemed => 'Code redeemed';

  @override
  String codeRewardDust(int dust) {
    return '+$dust star dust';
  }

  @override
  String codeRewardTokens(int count, String name) {
    return '+$count × $name';
  }

  @override
  String get codeRewardAdFree => 'Ads removed';

  @override
  String codeRewardItem(String name) {
    return 'New: $name';
  }

  @override
  String get codeRewardNothingNew =>
      'You already have everything this code gives.';

  @override
  String get codeAdFreeLinkTip =>
      'Link Google Play (Settings) and ad-free play comes along to a new phone.';

  @override
  String get shopDust => 'Dust';

  @override
  String dustPack(int dust) {
    final intl.NumberFormat dustNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String dustString = dustNumberFormat.format(dust);

    return '$dustString star dust';
  }

  @override
  String dustBonus(int percent) {
    return '$percent% more';
  }

  @override
  String get removeAds => 'Remove ads';

  @override
  String get removeAdsBody =>
      'No more ads between levels. Stays with your Google account, also on a new phone.';

  @override
  String dustBought(int dust) {
    final intl.NumberFormat dustNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String dustString = dustNumberFormat.format(dust);

    return '$dustString star dust added.';
  }

  @override
  String get storePending =>
      'Payment pending. It is added as soon as it goes through.';

  @override
  String get storeFailed => 'The purchase did not go through. Try again.';

  @override
  String get storeUnavailable =>
      'Purchases are not available right now. Make sure Google Play Store is installed and up to date.';

  @override
  String get dailyReminder => 'Daily reminder';

  @override
  String get reminderTitle => 'A new daily puzzle is ready';

  @override
  String get reminderBody => 'Today\'s puzzle is waiting for you.';

  @override
  String reminderBodyStreak(int count) {
    return 'Keep your $count-day streak going!';
  }

  @override
  String get reminderAskTitle => 'Remind you tomorrow?';

  @override
  String get reminderAskBody =>
      'We can send a notification when the next daily puzzle is ready. You can turn it off in Settings any time.';

  @override
  String get reminderAskYes => 'Yes, remind me';

  @override
  String get reminderAskNo => 'Not now';

  @override
  String get reminderDenied =>
      'Notifications are off for this app. You can allow them in the phone\'s settings.';

  @override
  String get cloudSaveTitle => 'Cloud save found';

  @override
  String get cloudSaveBody =>
      'This Google Play account has other progress saved. Which one do you want to keep? The other one is replaced.';

  @override
  String cloudSaveCloud(int level, int dust) {
    return 'Cloud: Level $level · $dust star dust';
  }

  @override
  String cloudSavePhone(int level, int dust) {
    return 'This phone: Level $level · $dust star dust';
  }

  @override
  String get cloudSaveUseCloud => 'Cloud';

  @override
  String get cloudSaveUsePhone => 'This phone';

  @override
  String cloudSaveRestored(int level) {
    return 'Cloud save loaded: Level $level.';
  }

  @override
  String get deleteAccount => 'Delete my account';

  @override
  String get deleteAccountTitle => 'Delete your account?';

  @override
  String get deleteAccountBody =>
      'Your profile name, streak, cloud save and leaderboard rows are deleted. Your level progress and star dust stay on this phone. This cannot be undone.';

  @override
  String get deleteAccountDone => 'Your account was deleted.';

  @override
  String get delete => 'Delete';

  @override
  String dailyServerError(String code) {
    return 'Something went wrong on the server ($code). Try again a little later.';
  }
}
