import '../core/logic_solver.dart';
import '../core/model.dart';
import '../core/rules.dart';
import '../game/hints.dart';

/// Turns a [Hint] into a Turkish explanation for the hint panel.
///
/// Kept apart from the core so the solver stays language-agnostic.
String hintText(Hint hint, Puzzle puzzle) {
  switch (hint.kind) {
    case HintKind.ruleBroken:
      final v = hint.violation!;
      return switch (v.type) {
        ViolationType.threeInARow =>
          'Yan yana üç aynı sembol olamaz. İşaretli hücrelerden birini değiştir.',
        ViolationType.tooManyInLine =>
          'Her satır ve sütunda 3 yıldız ve 3 ay olmalı. İşaretli '
              '${_lineName(v.cells)} bu sembolden fazla var.',
        ViolationType.constraintBroken => _markOf(puzzle, v.cells) ==
                ConstraintType.same
            ? '= ile bağlı hücreler aynı sembolü taşımalı.'
            : '× ile bağlı hücreler farklı sembol taşımalı.',
      };
    case HintKind.wrongCell:
      return 'İşaretli hücre yanlış. Şu an bir kural bozulmuyor ama bu '
          'sembolle bulmaca çözülemez. Hücreyi temizle.';
    case HintKind.reveal:
      return 'İşaretli hücre ${_name(hint.symbol!)} olmalı.';
    case HintKind.deduction:
      return _deductionText(hint.deduction!);
  }
}

String _deductionText(Deduction d) {
  final s = _name(d.symbol);
  final other = _name(d.symbol.opposite);
  switch (d.technique) {
    case Technique.pair:
      return 'Yan yana iki $other var. Üç $other yan yana gelemeyeceği için '
          'işaretli hücre $s olmalı.';
    case Technique.sandwich:
      return 'İki $other arasında tek bir boşluk var. Oraya $other gelirse '
          'üç $other yan yana olur, bu yüzden işaretli hücre $s olmalı.';
    case Technique.constraint:
      return d.constraint!.type == ConstraintType.same
          ? '= işareti iki hücrenin aynı olmasını ister. Komşusu $s olduğu '
              'için işaretli hücre de $s olmalı.'
          : '× işareti iki hücrenin farklı olmasını ister. Komşusu $other '
              'olduğu için işaretli hücre $s olmalı.';
    case Technique.lineFull:
      return 'Bu ${_lineName(d.line!)} zaten 3 $other var. Kalan hücreler '
          '$s olmalı.';
    case Technique.lineAnalysis:
      return 'Bu ${_lineAccusative(d.line!)} kurallara uygun doldurmanın '
          'her yolunda işaretli hücre $s çıkıyor. Satırdaki boşlukları ve '
          'işaretleri birlikte düşün.';
  }
}

String _name(CellSymbol s) => switch (s) {
      CellSymbol.star => 'yıldız',
      CellSymbol.moon => 'ay',
      CellSymbol.empty => 'boş',
    };

bool _isRow(List<CellPosition> cells) =>
    cells.length < 2 || cells.first.row == cells.last.row;

/// "satırda" / "sütunda".
String _lineName(List<CellPosition> cells) =>
    _isRow(cells) ? 'satırda' : 'sütunda';

/// "satırı" / "sütunu".
String _lineAccusative(List<CellPosition> cells) =>
    _isRow(cells) ? 'satırı' : 'sütunu';

ConstraintType? _markOf(Puzzle puzzle, List<CellPosition> cells) {
  for (final c in puzzle.constraints) {
    if (cells.contains(c.first) && cells.contains(c.second)) return c.type;
  }
  return null;
}
