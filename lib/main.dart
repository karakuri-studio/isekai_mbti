import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'dart:async';
import 'dart:math';

void main() {
  runApp(const IsekaiMBTIApp());
}

// ==========================================
// 1. データ定義セクション
// ==========================================

class GachaItem {
  final String n;
  final String r;
  const GachaItem(this.n, this.r);
}

class MBTIData {
  final String name, c1, c2, skill, desc, good, bad;
  final int hp, mp, str, def, agi, intStat;
  const MBTIData(
    this.name,
    this.c1,
    this.c2,
    this.hp,
    this.mp,
    this.str,
    this.def,
    this.agi,
    this.intStat,
    this.skill,
    this.desc,
    this.good,
    this.bad,
  );
}

const List<GachaItem> titles = [
  GachaItem("村の", "N"),
  GachaItem("普通の", "N"),
  GachaItem("迷える", "N"),
  GachaItem("孤高の", "R"),
  GachaItem("紅蓮の", "R"),
  GachaItem("閃光の", "R"),
  GachaItem("反逆の", "SR"),
  GachaItem("漆黒の", "SR"),
  GachaItem("幻影の", "SR"),
  GachaItem("世界を統べる", "SSR"),
  GachaItem("神に選ばれし", "SSR"),
  GachaItem("†終焉を齎す†", "UR"),
  GachaItem("👑創世の", "UR"),
];

const List<String> elements = [
  "🔥 炎",
  "❄️ 氷",
  "⚡ 雷",
  "🌪️ 風",
  "🌍 地",
  "✨ 光",
  "🌑 闇",
  "🍖 物理",
  "💸 金",
];

const List<GachaItem> weapons = [
  GachaItem("ただの木の枝", "N"),
  GachaItem("なまくら剣", "N"),
  GachaItem("お鍋のフタ", "N"),
  GachaItem("鋼の剣", "R"),
  GachaItem("魔法の杖", "R"),
  GachaItem("暗殺者の短剣", "R"),
  GachaItem("名刀・村正", "SR"),
  GachaItem("ミスリルスピア", "SR"),
  GachaItem("ドラゴンの爪", "SR"),
  GachaItem("魔剣ダインスレイヴ", "SSR"),
  GachaItem("聖弓フェイルノート", "SSR"),
  GachaItem("神創剣エクスカリバー", "UR"),
  GachaItem("全知全能の書", "UR"),
];

const List<GachaItem> armors = [
  GachaItem("布の服", "N"),
  GachaItem("ジャージ", "N"),
  GachaItem("皮の鎧", "R"),
  GachaItem("鉄の胸当て", "R"),
  GachaItem("みかわしの服", "SR"),
  GachaItem("大賢者のローブ", "SR"),
  GachaItem("竜鱗の鎧", "SSR"),
  GachaItem("英雄の盾", "SSR"),
  GachaItem("神衣アイギス", "UR"),
];

const List<GachaItem> accessories = [
  GachaItem("ただの石ころ", "N"),
  GachaItem("安全ピン", "N"),
  GachaItem("力の指輪", "R"),
  GachaItem("疾風のブーツ", "R"),
  GachaItem("星のペンダント", "SR"),
  GachaItem("身代わりの石", "SR"),
  GachaItem("狂戦士の腕輪", "SSR"),
  GachaItem("時詠みの懐中時計", "SSR"),
  GachaItem("女神の口づけ", "UR"),
];

const List<GachaItem> familiars = [
  GachaItem("スライム", "N"),
  GachaItem("野良犬", "N"),
  GachaItem("ゴブリン", "R"),
  GachaItem("フクロウ", "R"),
  GachaItem("ケルベロス", "SR"),
  GachaItem("ペガサス", "SR"),
  GachaItem("フェンリル", "SSR"),
  GachaItem("バハムート", "SSR"),
  GachaItem("古代竜(エンシェント)", "UR"),
];

final Map<String, MBTIData> mbtiDataPool = {
  "INTJ": const MBTIData(
    "闇の軍師",
    "#8e44ad",
    "#2c3e50",
    40,
    90,
    20,
    30,
    50,
    100,
    "完璧な計画",
    "敵の攻撃を完全に読み切り無効化する",
    "ENFP",
    "ESFJ",
  ),
  "INTP": const MBTIData(
    "錬金術師",
    "#2980b9",
    "#ecf0f1",
    30,
    100,
    10,
    20,
    40,
    95,
    "真理の探求",
    "ターン経過毎に魔法攻撃力が際限なく上昇",
    "ENTJ",
    "ESFP",
  ),
  "ENTJ": const MBTIData(
    "覇王",
    "#c0392b",
    "#f39c12",
    80,
    50,
    85,
    80,
    60,
    80,
    "圧倒的カリスマ",
    "場にいるだけで味方全体の全ステータス上昇",
    "INTP",
    "ISFJ",
  ),
  "ENTP": const MBTIData(
    "奇術師",
    "#e67e22",
    "#8e44ad",
    50,
    70,
    40,
    40,
    80,
    85,
    "悪魔の代弁者",
    "敵の防御力・耐性を確率で反転させる",
    "INFJ",
    "ISFP",
  ),
  "INFJ": const MBTIData(
    "予言者",
    "#1abc9c",
    "#bdc3c7",
    45,
    95,
    15,
    35,
    50,
    90,
    "未来視",
    "パーティの全滅を1度だけ予知し回避する",
    "ENTP",
    "ESTP",
  ),
  "INFP": const MBTIData(
    "吟遊詩人",
    "#2ecc71",
    "#f1c40f",
    35,
    80,
    20,
    25,
    70,
    80,
    "理想郷の歌",
    "ターン終了時に味方のHPとMPを微回復",
    "ENFJ",
    "ESTJ",
  ),
  "ENFJ": const MBTIData(
    "聖騎士",
    "#f1c40f",
    "#e74c3c",
    90,
    60,
    70,
    85,
    50,
    60,
    "聖者の導き",
    "味方が受ける致命的なダメージを肩代わりする",
    "INFP",
    "ISTP",
  ),
  "ENFP": const MBTIData(
    "精霊使い",
    "#ff9ff3",
    "#feca57",
    50,
    85,
    30,
    30,
    85,
    70,
    "無限の好奇心",
    "毎ターン、ランダムな精霊魔法が発動する",
    "INTJ",
    "ISTJ",
  ),
  "ISTJ": const MBTIData(
    "近衛兵",
    "#34495e",
    "#7f8c8d",
    85,
    20,
    70,
    100,
    40,
    50,
    "鉄の規律",
    "あらゆる状態異常を完全に無効化する",
    "ESTP",
    "ENFP",
  ),
  "ISFJ": const MBTIData(
    "神官",
    "#ecf0f1",
    "#3498db",
    70,
    70,
    30,
    80,
    40,
    60,
    "献身の盾",
    "味方のHPが減るほど自身の防御力が上昇",
    "ESFP",
    "ENTJ",
  ),
  "ESTJ": const MBTIData(
    "司令官",
    "#d35400",
    "#c0392b",
    95,
    30,
    80,
    90,
    50,
    60,
    "秩序の執行",
    "味方の通常攻撃が必ず命中し威力が上がる",
    "ISTP",
    "INFP",
  ),
  "ESFJ": const MBTIData(
    "勇者",
    "#f39c12",
    "#e74c3c",
    80,
    50,
    65,
    65,
    60,
    50,
    "絆の力",
    "生き残っている味方の数だけステータス倍増",
    "ISFP",
    "INTJ",
  ),
  "ISTP": const MBTIData(
    "隠密",
    "#2c3e50",
    "#e74c3c",
    60,
    30,
    85,
    50,
    95,
    50,
    "孤高の刃",
    "クリティカル率が常に2倍になる",
    "ESTJ",
    "ENFJ",
  ),
  "ISFP": const MBTIData(
    "狩人",
    "#27ae60",
    "#8e44ad",
    55,
    40,
    60,
    40,
    80,
    40,
    "芸術的感性",
    "スキル消費MPがランダムで0になる",
    "ESFJ",
    "ENTP",
  ),
  "ESTP": const MBTIData(
    "狂戦士",
    "#e67e22",
    "#f39c12",
    100,
    10,
    100,
    60,
    70,
    20,
    "スリルシーカー",
    "自身のHPが低いほど攻撃力が激増する",
    "ISTJ",
    "INFJ",
  ),
  "ESFP": const MBTIData(
    "踊り子",
    "#ff4757",
    "#1dd1a1",
    60,
    40,
    50,
    30,
    100,
    40,
    "宴の主役",
    "敵全体を一定確率で魅了し行動を封じる",
    "ISFJ",
    "INTP",
  ),
};

final Map<String, List<List<int>>> pixelShapes = {
  "INTJ": [
    [0, 0, 1, 1, 1, 1, 0, 0],
    [0, 1, 3, 3, 3, 3, 1, 0],
    [1, 4, 1, 1, 1, 4, 4, 1],
    [1, 4, 2, 2, 2, 2, 4, 1],
    [0, 1, 3, 3, 3, 3, 1, 0],
    [0, 1, 4, 4, 4, 4, 1, 0],
    [0, 1, 3, 3, 3, 3, 1, 0],
    [0, 1, 0, 0, 0, 0, 1, 0],
  ],
  "INTP": [
    [0, 0, 1, 1, 1, 1, 0, 0],
    [0, 1, 3, 3, 3, 3, 1, 0],
    [1, 2, 5, 1, 5, 1, 2, 1],
    [1, 2, 2, 2, 2, 2, 2, 1],
    [0, 1, 4, 4, 4, 4, 1, 0],
    [0, 1, 3, 3, 3, 3, 1, 0],
    [0, 1, 3, 3, 3, 3, 1, 0],
    [0, 1, 0, 0, 0, 0, 1, 0],
  ],
  "ENTJ": [
    [0, 1, 0, 1, 1, 0, 1, 0],
    [0, 1, 4, 4, 4, 4, 1, 0],
    [1, 2, 1, 1, 1, 2, 2, 1],
    [1, 2, 2, 2, 2, 2, 2, 1],
    [1, 3, 3, 3, 3, 3, 3, 1],
    [1, 3, 3, 4, 4, 3, 3, 1],
    [1, 3, 3, 3, 3, 3, 3, 1],
    [1, 0, 0, 0, 0, 0, 0, 1],
  ],
  "ENTP": [
    [0, 0, 1, 1, 1, 1, 0, 0],
    [0, 1, 1, 4, 4, 1, 1, 0],
    [1, 3, 3, 3, 3, 3, 3, 1],
    [1, 2, 1, 2, 1, 2, 2, 1],
    [0, 1, 4, 4, 4, 4, 1, 0],
    [0, 1, 3, 4, 4, 3, 1, 0],
    [0, 1, 3, 3, 3, 3, 1, 0],
    [0, 1, 0, 0, 0, 0, 1, 0],
  ],
  "INFJ": [
    [0, 0, 1, 1, 1, 1, 0, 0],
    [0, 1, 3, 3, 3, 3, 1, 0],
    [1, 4, 4, 4, 4, 4, 4, 1],
    [1, 2, 2, 2, 2, 2, 2, 1],
    [0, 1, 3, 3, 3, 3, 1, 0],
    [0, 1, 4, 4, 4, 4, 1, 0],
    [0, 1, 3, 3, 3, 3, 1, 0],
    [0, 1, 0, 0, 0, 0, 1, 0],
  ],
  "INFP": [
    [0, 0, 1, 1, 1, 1, 0, 0],
    [0, 1, 3, 3, 3, 3, 1, 4],
    [1, 2, 1, 2, 1, 2, 2, 1],
    [1, 2, 2, 2, 2, 2, 2, 1],
    [0, 1, 4, 4, 4, 4, 1, 0],
    [0, 1, 3, 4, 4, 3, 1, 0],
    [0, 1, 3, 4, 4, 3, 1, 0],
    [0, 1, 0, 0, 0, 0, 1, 0],
  ],
  "ENFJ": [
    [0, 0, 1, 4, 4, 1, 0, 0],
    [0, 1, 3, 3, 3, 3, 1, 0],
    [1, 3, 1, 1, 1, 3, 3, 1],
    [1, 3, 2, 2, 2, 2, 3, 1],
    [0, 1, 4, 4, 4, 4, 1, 0],
    [0, 1, 3, 4, 4, 3, 1, 0],
    [0, 1, 3, 4, 4, 3, 1, 0],
    [1, 1, 0, 0, 0, 0, 1, 1],
  ],
  "ENFP": [
    [0, 1, 1, 1, 1, 1, 0, 0],
    [1, 3, 3, 3, 3, 3, 1, 0],
    [1, 3, 2, 1, 2, 1, 2, 1],
    [0, 1, 2, 2, 2, 2, 2, 1],
    [0, 1, 4, 4, 4, 4, 1, 0],
    [0, 1, 3, 3, 3, 3, 1, 0],
    [0, 1, 3, 3, 3, 3, 1, 0],
    [0, 1, 0, 0, 0, 0, 1, 0],
  ],
  "ISTJ": [
    [0, 0, 1, 1, 1, 1, 0, 0],
    [0, 1, 4, 4, 4, 4, 1, 0],
    [1, 4, 1, 1, 1, 4, 4, 1],
    [1, 4, 2, 2, 2, 2, 4, 1],
    [0, 1, 3, 3, 3, 3, 1, 0],
    [0, 1, 3, 3, 3, 3, 1, 0],
    [0, 1, 3, 3, 3, 3, 1, 0],
    [1, 1, 0, 0, 0, 0, 1, 1],
  ],
  "ISFJ": [
    [0, 0, 1, 1, 1, 1, 0, 0],
    [0, 1, 3, 3, 3, 3, 1, 0],
    [1, 2, 1, 1, 1, 2, 2, 1],
    [1, 2, 2, 2, 2, 2, 2, 1],
    [0, 1, 4, 4, 4, 4, 1, 0],
    [0, 1, 3, 4, 4, 3, 1, 0],
    [0, 1, 3, 3, 3, 3, 1, 0],
    [0, 1, 0, 0, 0, 0, 1, 0],
  ],
  "ESTJ": [
    [0, 0, 1, 1, 1, 1, 0, 0],
    [0, 1, 4, 4, 4, 4, 1, 0],
    [1, 4, 4, 4, 4, 4, 4, 1],
    [1, 2, 1, 2, 1, 2, 2, 1],
    [0, 1, 3, 3, 3, 3, 1, 0],
    [0, 1, 3, 4, 4, 3, 1, 0],
    [0, 1, 3, 3, 3, 3, 1, 0],
    [0, 1, 0, 0, 0, 0, 1, 0],
  ],
  "ESFJ": [
    [0, 0, 1, 1, 1, 1, 0, 0],
    [0, 1, 3, 3, 3, 3, 1, 0],
    [1, 4, 4, 4, 4, 4, 4, 1],
    [1, 2, 1, 1, 1, 2, 2, 1],
    [0, 1, 3, 4, 4, 3, 1, 0],
    [0, 1, 3, 3, 3, 3, 1, 0],
    [0, 1, 3, 3, 3, 3, 1, 0],
    [0, 1, 0, 0, 0, 0, 1, 0],
  ],
  "ISTP": [
    [0, 0, 1, 1, 1, 1, 0, 0],
    [0, 1, 3, 3, 3, 3, 1, 0],
    [1, 3, 1, 2, 1, 3, 3, 1],
    [1, 3, 3, 3, 3, 3, 3, 1],
    [0, 1, 4, 4, 4, 4, 1, 0],
    [0, 1, 3, 3, 3, 3, 1, 0],
    [0, 1, 4, 4, 4, 4, 1, 0],
    [0, 1, 0, 0, 0, 0, 1, 0],
  ],
  "ISFP": [
    [0, 1, 0, 1, 1, 0, 1, 0],
    [0, 1, 3, 3, 3, 3, 1, 0],
    [1, 2, 1, 1, 1, 2, 2, 1],
    [1, 2, 2, 2, 2, 2, 2, 1],
    [0, 1, 4, 4, 4, 4, 1, 0],
    [0, 1, 3, 4, 4, 3, 1, 0],
    [0, 1, 3, 3, 3, 3, 1, 0],
    [0, 1, 0, 0, 0, 0, 1, 0],
  ],
  "ESTP": [
    [0, 0, 0, 1, 1, 0, 0, 0],
    [0, 0, 1, 4, 4, 1, 0, 0],
    [0, 1, 2, 1, 1, 2, 1, 0],
    [1, 2, 2, 2, 2, 2, 2, 1],
    [0, 1, 3, 3, 3, 3, 1, 0],
    [0, 1, 2, 3, 3, 2, 1, 0],
    [0, 1, 3, 3, 3, 3, 1, 0],
    [0, 1, 0, 0, 0, 0, 1, 0],
  ],
  "ESFP": [
    [0, 0, 1, 1, 1, 1, 0, 0],
    [0, 1, 3, 3, 3, 3, 1, 0],
    [1, 2, 1, 2, 1, 2, 2, 1],
    [1, 4, 2, 2, 2, 2, 4, 1],
    [0, 1, 4, 2, 2, 4, 1, 0],
    [0, 1, 3, 3, 3, 3, 1, 0],
    [0, 1, 2, 2, 2, 2, 1, 0],
    [0, 1, 0, 0, 0, 0, 1, 0],
  ],
};

// ==========================================
// 2. アプリ本体 & ユーティリティ
// ==========================================

class IsekaiMBTIApp extends StatelessWidget {
  const IsekaiMBTIApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'MBTI 転生ステータス',
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: Colors.black,
        fontFamily: 'monospace', // レトロ感を出すため monospace 指定
      ),
      home: const MainScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

Color hexToColor(String hexString) {
  final buffer = StringBuffer();
  if (hexString.length == 6 || hexString.length == 7) buffer.write('ff');
  buffer.write(hexString.replaceFirst('#', ''));
  return Color(int.parse(buffer.toString(), radix: 16));
}

int getSeed(String input) {
  int h = 0;
  for (int i = 0; i < input.length; i++) {
    h = 31 * h + input.codeUnitAt(i);
  }
  return h & 0xFFFFFFFF;
}

String getCauseOfDeath(String name, Random rng) {
  List<String> causes = [
    '$name は トラックにはねられ',
    '$name は 徹夜のコーディングにより',
    '$name の 顔面にスマホが落ちてきて',
    '$name が くしゃみをした拍子に',
    '$name が タンスの角に小指をぶつけて',
    '$name は ガチャで爆死したショックで',
    '$name は 勇者召喚陣にたまたま巻き込まれ',
    '$name が 「働きたくない」と強く願った結果',
  ];
  return causes[rng.nextInt(causes.length)];
}

GachaItem getGachaItem(List<GachaItem> arr, Random rng) {
  int roll = rng.nextInt(100) + 1;
  String targetRarity = "N";
  if (roll > 99)
    targetRarity = "UR";
  else if (roll > 90)
    targetRarity = "SSR";
  else if (roll > 70)
    targetRarity = "SR";
  else if (roll > 40)
    targetRarity = "R";
  else
    targetRarity = "N";

  List<GachaItem> filtered = arr.where((i) => i.r == targetRarity).toList();
  List<GachaItem> pool = filtered.isNotEmpty ? filtered : arr;
  return pool[rng.nextInt(pool.length)];
}

Color getRarityColor(String r) {
  switch (r) {
    case 'N':
      return const Color(0xFFbdc3c7);
    case 'R':
      return const Color(0xFF3498db);
    case 'SR':
      return const Color(0xFF9b59b6);
    case 'SSR':
      return const Color(0xFFf1c40f);
    case 'UR':
      return Colors.white; // 虹色は描画時に対応
    default:
      return Colors.white;
  }
}

// ==========================================
// 3. CRTエフェクト & UIコンポーネント
// ==========================================

class CRTEffect extends StatefulWidget {
  final Widget child;
  const CRTEffect({Key? key, required this.child}) : super(key: key);

  @override
  State<CRTEffect> createState() => _CRTEffectState();
}

class _CRTEffectState extends State<CRTEffect>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 4),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        widget.child,
        // スキャンライン
        IgnorePointer(
          child: AnimatedBuilder(
            animation: _controller,
            builder: (context, child) {
              return Transform.translate(
                offset: Offset(
                  0,
                  -100 +
                      (MediaQuery.of(context).size.height + 200) *
                          _controller.value,
                ),
                child: Container(
                  height: 10,
                  color: Colors.white.withOpacity(0.05),
                ),
              );
            },
          ),
        ),
        // ノイズオーバーレイ
        IgnorePointer(child: Container(color: Colors.black.withOpacity(0.05))),
      ],
    );
  }
}

class RPGWindow extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry padding;

  const RPGWindow({
    Key? key,
    required this.child,
    this.padding = const EdgeInsets.all(16),
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: padding,
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.black,
        border: Border.all(color: const Color(0xFFecf0f1), width: 4),
        borderRadius: BorderRadius.circular(4),
        boxShadow: const [
          BoxShadow(color: Colors.black, spreadRadius: -2),
          BoxShadow(color: Color(0xFFecf0f1), spreadRadius: -4),
        ],
      ),
      child: child,
    );
  }
}

class RPGButton extends StatelessWidget {
  final String label;
  final VoidCallback onPressed;
  final Color borderColor;
  final Color textColor;

  const RPGButton({
    Key? key,
    required this.label,
    required this.onPressed,
    this.borderColor = const Color(0xFFecf0f1),
    this.textColor = const Color(0xFFecf0f1),
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onPressed,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
        decoration: BoxDecoration(
          border: Border.all(color: borderColor, width: 2),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('▶', style: TextStyle(color: textColor, fontSize: 12)),
            Text(
              label,
              style: TextStyle(
                color: textColor,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ==========================================
// 4. メイン画面制御
// ==========================================

class MainScreen extends StatefulWidget {
  const MainScreen({Key? key}) : super(key: key);

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  String _currentScreen = 'home'; // home, select, loading, result
  String _heroName = "ナナシ";
  String _selectedType = "INTJ";
  Map<String, dynamic> _resultData = {};

  final TextEditingController _nameController = TextEditingController();

  void _goSelect() {
    setState(() {
      _heroName = _nameController.text.trim().isEmpty
          ? "ナナシ"
          : _nameController.text.trim();
      _currentScreen = 'select';
    });
  }

  void _rollDice() {
    _heroName = _nameController.text.trim().isEmpty
        ? "ナナシ"
        : _nameController.text.trim();
    final types = mbtiDataPool.keys.toList();
    _generate(types[Random().nextInt(types.length)]);
  }

  void _generate(String type) {
    setState(() {
      _selectedType = type;
      _currentScreen = 'loading';
    });

    Future.delayed(const Duration(milliseconds: 2500), () {
      if (!mounted) return;
      _buildResultData();
      setState(() {
        _currentScreen = 'result';
      });
    });
  }

  void _buildResultData() {
    final rng = Random(getSeed(_heroName + _selectedType));
    final isShiny = rng.nextInt(100) < 10;

    _resultData = {
      'cause': getCauseOfDeath(_heroName, rng),
      'isShiny': isShiny,
      'title': getGachaItem(titles, rng),
      'elem': elements[rng.nextInt(elements.length)],
      'wep': getGachaItem(weapons, rng),
      'arm': getGachaItem(armors, rng),
      'acc': getGachaItem(accessories, rng),
      'pet': getGachaItem(familiars, rng),
      'luk': rng.nextInt(256),
      'chu': rng.nextInt(256),
      'lazy': rng.nextInt(256),
      'com': rng.nextInt(256),
      'rng': rng, // ピクセルアート描画用に保持
    };
  }

  void _retry() {
    setState(() {
      _currentScreen = 'home';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CRTEffect(
        child: Center(
          child: Container(
            constraints: const BoxConstraints(maxWidth: 420),
            padding: const EdgeInsets.all(20),
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 300),
              child: _buildScreen(),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildScreen() {
    switch (_currentScreen) {
      case 'home':
        return HomePanel(
          nameController: _nameController,
          onGoSelect: _goSelect,
          onRollDice: _rollDice,
        );
      case 'select':
        return SelectPanel(onSelect: _generate, onBack: _retry);
      case 'loading':
        return const LoadingPanel();
      case 'result':
        return ResultPanel(
          heroName: _heroName,
          type: _selectedType,
          data: _resultData,
          onRetry: _retry,
        );
      default:
        return const SizedBox.shrink();
    }
  }
}

// ==========================================
// 5. 各画面パネル
// ==========================================

class HomePanel extends StatelessWidget {
  final TextEditingController nameController;
  final VoidCallback onGoSelect;
  final VoidCallback onRollDice;

  const HomePanel({
    Key? key,
    required this.nameController,
    required this.onGoSelect,
    required this.onRollDice,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      key: const ValueKey('home'),
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const SizedBox(height: 60),
        const Text(
          '異世界転生\nMBTI',
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 38,
            color: Color(0xFFf1c40f),
            height: 1.2,
            fontWeight: FontWeight.bold,
            shadows: [Shadow(color: Color(0xFFe74c3c), offset: Offset(2, 2))],
          ),
        ),
        const SizedBox(height: 10),
        const Text(
          '- 16 TYPES RPG -',
          style: TextStyle(
            fontSize: 12,
            color: Color(0xFF7f8c8d),
            letterSpacing: 4,
          ),
        ),
        const Spacer(),
        RPGWindow(
          child: Column(
            children: [
              const Text(
                '転生する者の名を入力せよ',
                style: TextStyle(color: Color(0xFF7f8c8d), fontSize: 14),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: nameController,
                textAlign: TextAlign.center,
                style: const TextStyle(color: Colors.white, fontSize: 20),
                decoration: const InputDecoration(
                  hintText: 'ナナシ',
                  hintStyle: TextStyle(color: Colors.white30),
                  enabledBorder: UnderlineInputBorder(
                    borderSide: BorderSide(color: Color(0xFF7f8c8d), width: 2),
                  ),
                  focusedBorder: UnderlineInputBorder(
                    borderSide: BorderSide(color: Color(0xFFf1c40f), width: 2),
                  ),
                ),
              ),
              const SizedBox(height: 24),
              RPGButton(label: 'クラスを選ぶ (Select)', onPressed: onGoSelect),
              const SizedBox(height: 12),
              RPGButton(
                label: '運命に委ねる (Random)',
                onPressed: onRollDice,
                borderColor: const Color(0xFFf1c40f),
                textColor: const Color(0xFFf1c40f),
              ),
            ],
          ),
        ),
        const SizedBox(height: 40),
      ],
    );
  }
}

class SelectPanel extends StatelessWidget {
  final Function(String) onSelect;
  final VoidCallback onBack;

  const SelectPanel({Key? key, required this.onSelect, required this.onBack})
    : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      key: const ValueKey('select'),
      children: [
        const SizedBox(height: 40),
        const RPGWindow(
          padding: EdgeInsets.all(12),
          child: Center(
            child: Text('汝の魂の形（MBTI）を選べ', style: TextStyle(fontSize: 14)),
          ),
        ),
        const SizedBox(height: 16),
        Expanded(
          child: GridView.count(
            crossAxisCount: 2,
            mainAxisSpacing: 8,
            crossAxisSpacing: 8,
            childAspectRatio: 2.5,
            children: mbtiDataPool.keys.map((type) {
              return InkWell(
                onTap: () => onSelect(type),
                child: Container(
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: const Color(0xFF7f8c8d),
                      width: 2,
                    ),
                  ),
                  child: Text(
                    type,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
        ),
        RPGButton(
          label: '戻る',
          onPressed: onBack,
          borderColor: const Color(0xFF7f8c8d),
          textColor: const Color(0xFF7f8c8d),
        ),
        const SizedBox(height: 20),
      ],
    );
  }
}

class LoadingPanel extends StatefulWidget {
  const LoadingPanel({Key? key}) : super(key: key);
  @override
  State<LoadingPanel> createState() => _LoadingPanelState();
}

class _LoadingPanelState extends State<LoadingPanel> {
  int _tick = 0;
  late Timer _timer;
  final List<String> texts = ["🌀 次元転送中...", "⚔️ 装備抽選中...", "🔥 スキル解放..."];

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(
      const Duration(milliseconds: 300),
      (t) => setState(() => _tick++),
    );
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      key: const ValueKey('loading'),
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          texts[_tick % texts.length],
          style: const TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            color: Colors.amber,
            shadows: [Shadow(color: Colors.amberAccent, blurRadius: 10)],
          ),
        ),
        const SizedBox(height: 20),
        Text(
          'ステータス構築中\nRNG Seed: ${Random().nextInt(999999)}',
          textAlign: TextAlign.center,
          style: const TextStyle(color: Colors.white70, fontSize: 14),
        ),
      ],
    );
  }
}

class ResultPanel extends StatefulWidget {
  final String heroName;
  final String type;
  final Map<String, dynamic> data;
  final VoidCallback onRetry;

  const ResultPanel({
    Key? key,
    required this.heroName,
    required this.type,
    required this.data,
    required this.onRetry,
  }) : super(key: key);

  @override
  State<ResultPanel> createState() => _ResultPanelState();
}

class _ResultPanelState extends State<ResultPanel> {
  String _typedText = "";
  bool _showContent = false;
  List<double> _statWidths = [0, 0, 0, 0, 0, 0];
  Timer? _typingTimer;

  @override
  void initState() {
    super.initState();
    _startTyping();
  }

  @override
  void dispose() {
    _typingTimer?.cancel();
    super.dispose();
  }

  void _startTyping() {
    final mbti = mbtiDataPool[widget.type]!;
    final fullText =
        "${widget.data['cause']}\n異世界に 転生した！\n天職は ${widget.type} (${mbti.name}) だ！";
    int index = 0;

    _typingTimer = Timer.periodic(const Duration(milliseconds: 40), (timer) {
      if (!mounted) return;
      setState(() {
        _typedText += fullText[index];
        index++;
        if (index >= fullText.length) {
          timer.cancel();
          _showContentAndAnimateStats();
        }
      });
    });
  }

  void _showContentAndAnimateStats() {
    Future.delayed(const Duration(milliseconds: 400), () {
      if (!mounted) return;
      setState(() => _showContent = true);
      _animateStat(0);
    });
  }

  void _animateStat(int index) {
    if (index >= 6 || !mounted) return;
    Future.delayed(const Duration(milliseconds: 150), () {
      if (!mounted) return;
      final mbti = mbtiDataPool[widget.type]!;
      final values = [
        mbti.hp,
        mbti.mp,
        mbti.str,
        mbti.def,
        mbti.agi,
        mbti.intStat,
      ];
      setState(() {
        _statWidths[index] = values[index] / 100.0;
      });
      _animateStat(index + 1);
    });
  }

  void _shareResult() {
    final mbti = mbtiDataPool[widget.type]!;
    final nick = (widget.data['title'] as GachaItem).n;
    final wep = (widget.data['wep'] as GachaItem).n;
    final text =
        "【MBTI異世界転生】\n$nick勇者 ${widget.heroName}\nクラス: ${widget.type} (${mbti.name})\n武器: $wep\n固有スキル: ${mbti.skill}\n#MBTI転生 #KarakuriStudio";

    Clipboard.setData(ClipboardData(text: text)).then((_) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text(
            'ステータスをコピーしました！SNSの酒場で自慢しよう。',
            style: TextStyle(fontFamily: 'monospace'),
          ),
          backgroundColor: Colors.amber.shade900,
          duration: const Duration(seconds: 3),
        ),
      );
    });
  }

  Widget _buildRarityText(GachaItem item) {
    Color color = getRarityColor(item.r);
    Widget textW = Text(
      '[${item.r}] ${item.n}',
      style: TextStyle(
        color: item.r == 'UR' ? Colors.white : color,
        fontWeight: item.r == 'SSR' || item.r == 'UR'
            ? FontWeight.bold
            : FontWeight.normal,
        shadows: ['SR', 'SSR', 'UR'].contains(item.r)
            ? [Shadow(color: color, blurRadius: item.r == 'UR' ? 10 : 5)]
            : null,
      ),
      textAlign: TextAlign.right,
    );

    if (item.r == 'UR') {
      return ShaderMask(
        shaderCallback: (bounds) => const LinearGradient(
          colors: [
            Color(0xFFff4757),
            Color(0xFFffa502),
            Color(0xFF2ed573),
            Color(0xFF1e90ff),
            Color(0xFF3742fa),
          ],
        ).createShader(bounds),
        child: textW,
      );
    }
    return textW;
  }

  Widget _buildStatBar(String label, int val, Color color, int index) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6.0),
      child: Row(
        children: [
          SizedBox(
            width: 40,
            child: Text(label, style: const TextStyle(fontSize: 14)),
          ),
          Expanded(
            child: LayoutBuilder(
              builder: (context, constraints) {
                return Container(
                  height: 12,
                  margin: const EdgeInsets.symmetric(horizontal: 10),
                  decoration: BoxDecoration(
                    color: const Color(0xFF222222),
                    border: Border.all(color: const Color(0xFF7f8c8d)),
                  ),
                  alignment: Alignment.centerLeft,
                  child: AnimatedContainer(
                    duration: const Duration(seconds: 1),
                    curve: Curves.easeOutCubic,
                    height: 12,
                    width: constraints.maxWidth * _statWidths[index],
                    color: color,
                  ),
                );
              },
            ),
          ),
          SizedBox(
            width: 35,
            child: Text(
              val.toString(),
              textAlign: TextAlign.right,
              style: const TextStyle(fontSize: 14),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final mbti = mbtiDataPool[widget.type]!;

    return SingleChildScrollView(
      key: const ValueKey('result'),
      child: Column(
        children: [
          // メッセージボックス
          RPGWindow(
            padding: const EdgeInsets.all(16),
            child: ConstrainedBox(
              constraints: const BoxConstraints(minHeight: 80),
              child: Text(
                "$_typedText▼",
                style: const TextStyle(fontSize: 15, height: 1.6),
              ),
            ),
          ),
          const SizedBox(height: 16),

          // メインコンテンツ (アニメーション表示)
          AnimatedOpacity(
            opacity: _showContent ? 1.0 : 0.0,
            duration: const Duration(milliseconds: 500),
            child: _showContent
                ? RPGWindow(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // ヘッダー部
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            // ドット絵キャンバス
                            Stack(
                              clipBehavior: Clip.none,
                              children: [
                                Container(
                                  width: 96,
                                  height: 96,
                                  decoration: BoxDecoration(
                                    color: const Color(0xFF111111),
                                    border: Border.all(
                                      color: const Color(0xFF7f8c8d),
                                      width: 4,
                                    ),
                                  ),
                                  child: TweenAnimationBuilder(
                                    tween: Tween<double>(begin: 0, end: 1),
                                    duration: const Duration(seconds: 1),
                                    builder: (context, val, child) =>
                                        Transform.translate(
                                          offset: Offset(
                                            0,
                                            sin(val * pi * 2) * 4,
                                          ),
                                          child: child,
                                        ),
                                    child: CustomPaint(
                                      painter: PixelArtPainter(
                                        shape:
                                            pixelShapes[widget.type] ??
                                            pixelShapes["INTJ"]!,
                                        c1: hexToColor(mbti.c1),
                                        c2: hexToColor(mbti.c2),
                                        isShiny: widget.data['isShiny'],
                                        rng: widget.data['rng'],
                                      ),
                                    ),
                                  ),
                                ),
                                if (widget.data['isShiny'])
                                  Positioned(
                                    top: -10,
                                    left: -10,
                                    child: Transform.rotate(
                                      angle: -0.2,
                                      child: Container(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 4,
                                          vertical: 2,
                                        ),
                                        decoration: BoxDecoration(
                                          gradient: const LinearGradient(
                                            colors: [
                                              Colors.red,
                                              Colors.yellow,
                                              Colors.green,
                                            ],
                                          ),
                                          border: Border.all(
                                            color: Colors.white,
                                          ),
                                          borderRadius: BorderRadius.circular(
                                            4,
                                          ),
                                        ),
                                        child: const Text(
                                          '✨Shiny✨',
                                          style: TextStyle(
                                            color: Colors.black,
                                            fontSize: 10,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                              ],
                            ),
                            const SizedBox(width: 16),
                            // 名前・クラス情報
                            Expanded(
                              child: Container(
                                decoration: const BoxDecoration(
                                  border: Border(
                                    bottom: BorderSide(
                                      color: Color(0xFF7f8c8d),
                                      style: BorderStyle.solid,
                                    ),
                                  ),
                                ),
                                padding: const EdgeInsets.only(bottom: 8),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      children: [
                                        _buildRarityText(widget.data['title']),
                                        const SizedBox(width: 4),
                                        Text(
                                          (widget.data['title'] as GachaItem).n,
                                          style: const TextStyle(
                                            fontSize: 12,
                                            color: Color(0xFF7f8c8d),
                                          ),
                                        ),
                                      ],
                                    ),
                                    Text(
                                      widget.heroName,
                                      style: const TextStyle(
                                        fontSize: 22,
                                        color: Color(0xFFf1c40f),
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    Text(
                                      '${widget.type} (${mbti.name})',
                                      style: const TextStyle(fontSize: 14),
                                    ),
                                    Container(
                                      margin: const EdgeInsets.only(top: 4),
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 6,
                                        vertical: 2,
                                      ),
                                      decoration: BoxDecoration(
                                        color: const Color(0xFF333333),
                                        borderRadius: BorderRadius.circular(2),
                                      ),
                                      child: Text(
                                        widget.data['elem'],
                                        style: const TextStyle(fontSize: 10),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 20),

                        // パラメータ
                        _buildStatBar(
                          'HP',
                          mbti.hp,
                          const Color(0xFF2ecc71),
                          0,
                        ),
                        _buildStatBar(
                          'MP',
                          mbti.mp,
                          const Color(0xFF3498db),
                          1,
                        ),
                        _buildStatBar(
                          'STR',
                          mbti.str,
                          const Color(0xFFe74c3c),
                          2,
                        ),
                        _buildStatBar(
                          'DEF',
                          mbti.def,
                          const Color(0xFFe67e22),
                          3,
                        ),
                        _buildStatBar(
                          'AGI',
                          mbti.agi,
                          const Color(0xFFf1c40f),
                          4,
                        ),
                        _buildStatBar(
                          'INT',
                          mbti.intStat,
                          const Color(0xFF9b59b6),
                          5,
                        ),
                        const SizedBox(height: 20),

                        // 隠しステータス
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: const Color(0xFF111111),
                            border: Border.all(color: const Color(0xFF555555)),
                          ),
                          child: Row(
                            children: [
                              Expanded(
                                child: Column(
                                  children: [
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        const Text(
                                          '運(LUK)',
                                          style: TextStyle(
                                            color: Color(0xFF7f8c8d),
                                            fontSize: 12,
                                          ),
                                        ),
                                        Text(
                                          widget.data['luk'].toString().padLeft(
                                            3,
                                            '0',
                                          ),
                                          style: const TextStyle(fontSize: 12),
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 8),
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        const Text(
                                          'サボり癖',
                                          style: TextStyle(
                                            color: Color(0xFF7f8c8d),
                                            fontSize: 12,
                                          ),
                                        ),
                                        Text(
                                          widget.data['lazy']
                                              .toString()
                                              .padLeft(3, '0'),
                                          style: const TextStyle(fontSize: 12),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(width: 16),
                              Expanded(
                                child: Column(
                                  children: [
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        const Text(
                                          '厨二病度',
                                          style: TextStyle(
                                            color: Color(0xFF7f8c8d),
                                            fontSize: 12,
                                          ),
                                        ),
                                        Text(
                                          widget.data['chu'].toString().padLeft(
                                            3,
                                            '0',
                                          ),
                                          style: const TextStyle(fontSize: 12),
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 8),
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        const Text(
                                          'コミュ力',
                                          style: TextStyle(
                                            color: Color(0xFF7f8c8d),
                                            fontSize: 12,
                                          ),
                                        ),
                                        Text(
                                          widget.data['com'].toString().padLeft(
                                            3,
                                            '0',
                                          ),
                                          style: const TextStyle(fontSize: 12),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 20),

                        // 装備
                        const Text(
                          '▼ 装備 ＆ 使い魔',
                          style: TextStyle(
                            color: Color(0xFFf1c40f),
                            fontSize: 14,
                          ),
                        ),
                        const Divider(color: Color(0xFF333333)),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text(
                              '武:',
                              style: TextStyle(
                                color: Color(0xFF7f8c8d),
                                fontSize: 14,
                              ),
                            ),
                            _buildRarityText(widget.data['wep']),
                          ],
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text(
                              '防:',
                              style: TextStyle(
                                color: Color(0xFF7f8c8d),
                                fontSize: 14,
                              ),
                            ),
                            _buildRarityText(widget.data['arm']),
                          ],
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text(
                              '飾:',
                              style: TextStyle(
                                color: Color(0xFF7f8c8d),
                                fontSize: 14,
                              ),
                            ),
                            _buildRarityText(widget.data['acc']),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text(
                              '伴:',
                              style: TextStyle(
                                color: Color(0xFF7f8c8d),
                                fontSize: 14,
                              ),
                            ),
                            _buildRarityText(widget.data['pet']),
                          ],
                        ),
                        const SizedBox(height: 20),

                        // スキル
                        const Text(
                          '▼ 固有スキル',
                          style: TextStyle(
                            color: Color(0xFFf1c40f),
                            fontSize: 14,
                          ),
                        ),
                        const Divider(color: Color(0xFF333333)),
                        Text(
                          mbti.skill,
                          style: const TextStyle(color: Color(0xFFf1c40f)),
                        ),
                        Text(
                          mbti.desc,
                          style: const TextStyle(
                            fontSize: 12,
                            color: Color(0xFF7f8c8d),
                          ),
                        ),
                        const SizedBox(height: 20),

                        // 相性
                        const Text(
                          '▼ ギルド相性',
                          style: TextStyle(
                            color: Color(0xFFf1c40f),
                            fontSize: 14,
                          ),
                        ),
                        const Divider(color: Color(0xFF333333)),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text(
                              '◎ 最高の相棒:',
                              style: TextStyle(
                                color: Color(0xFF2ecc71),
                                fontSize: 14,
                              ),
                            ),
                            Text(
                              '${mbti.good} (${mbtiDataPool[mbti.good]!.name})',
                              style: const TextStyle(fontSize: 14),
                            ),
                          ],
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text(
                              '× 犬猿の仲:',
                              style: TextStyle(
                                color: Color(0xFFe74c3c),
                                fontSize: 14,
                              ),
                            ),
                            Text(
                              '${mbti.bad} (${mbtiDataPool[mbti.bad]!.name})',
                              style: const TextStyle(fontSize: 14),
                            ),
                          ],
                        ),

                        const SizedBox(height: 30),
                        RPGButton(
                          label: 'ギルドに報告する (Share)',
                          onPressed: _shareResult,
                          borderColor: const Color(0xFFf1c40f),
                          textColor: const Color(0xFFf1c40f),
                        ),
                        const SizedBox(height: 12),
                        RPGButton(
                          label: 'もう一度転生する',
                          onPressed: widget.onRetry,
                          borderColor: const Color(0xFF7f8c8d),
                          textColor: const Color(0xFF7f8c8d),
                        ),
                      ],
                    ),
                  )
                : const SizedBox.shrink(),
          ),
        ],
      ),
    );
  }
}

// ピクセルアート描画用 CustomPainter
class PixelArtPainter extends CustomPainter {
  final List<List<int>> shape;
  final Color c1;
  final Color c2;
  final bool isShiny;
  final Random rng;

  PixelArtPainter({
    required this.shape,
    required this.c1,
    required this.c2,
    required this.isShiny,
    required this.rng,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final double pSize = size.width / 8;

    Color mainColor = c1;
    Color subColor = c2;

    if (isShiny) {
      const neons = [
        Color(0xFFff00ff),
        Color(0xFF00ffff),
        Color(0xFF00ff00),
        Color(0xFFffff00),
        Color(0xFFff0000),
        Color(0xFFffffff),
      ];
      mainColor = neons[rng.nextInt(neons.length)];
      subColor = neons[(rng.nextInt(neons.length) + 1) % neons.length];
    }

    final paint = Paint();
    for (int y = 0; y < 8; y++) {
      for (int x = 0; x < 8; x++) {
        int code = shape[y][x];
        if (code == 0) continue;

        if (code == 1)
          paint.color = Colors.black;
        else if (code == 2)
          paint.color = isShiny
              ? const Color(0xFFe056fd)
              : const Color(0xFFf1c27d);
        else if (code == 3)
          paint.color = mainColor;
        else if (code == 4)
          paint.color = subColor;
        else if (code == 5)
          paint.color = Colors.white;

        canvas.drawRect(
          Rect.fromLTWH(x * pSize, y * pSize, pSize, pSize),
          paint,
        );
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
