// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class AppLocalizationsJa extends AppLocalizations {
  AppLocalizationsJa([String locale = 'ja']) : super(locale);

  @override
  String get appName => 'Select プレイグラウンド';

  @override
  String get themeMode => 'テーマ';

  @override
  String get themeSystem => 'システムに従う';

  @override
  String get themeLight => 'ライト';

  @override
  String get themeDark => 'ダーク';

  @override
  String get languageTooltip => '言語';

  @override
  String get entryPoint => '入口';

  @override
  String get delegateLabel => 'デリゲート';

  @override
  String get selectionMode => '選択モード';

  @override
  String get tileVariant => 'タイルスタイル';

  @override
  String get seedColor => 'シードカラー';

  @override
  String columns(int value) {
    return '列数（$value）';
  }

  @override
  String aspectRatio(String value) {
    return 'アスペクト比（$value）';
  }

  @override
  String spacing(int value) {
    return '間隔（$value）';
  }

  @override
  String columnSpacing(int value) {
    return '列間隔（$value）';
  }

  @override
  String rowSpacing(int value) {
    return '行間隔（$value）';
  }

  @override
  String runSpacing(int value) {
    return '折り返し間隔（$value）';
  }

  @override
  String get single => '単一';

  @override
  String get multiple => '複数';

  @override
  String get filled => '塗りつぶし';

  @override
  String get outlined => '枠線';

  @override
  String get elevated => '立体';

  @override
  String get text => 'テキスト';

  @override
  String get scrollable => 'スクロール可';

  @override
  String get searchEnabled => '検索';

  @override
  String get direction => '方向';

  @override
  String get directionBelow => '下';

  @override
  String get directionAbove => '上';

  @override
  String get directionAdaptive => '自動';

  @override
  String get buttonVariant => 'ボタンスタイル';

  @override
  String get brightness => '明暗';

  @override
  String get follow => 'アプリに従う';

  @override
  String get light => '明るい';

  @override
  String get dark => '暗い';

  @override
  String get layoutList => 'リスト';

  @override
  String get layoutGrid => 'グリッド';

  @override
  String get layoutWrap => '折り返し';

  @override
  String get layoutCascading => 'カスケード';

  @override
  String get layoutTabNav => 'タブナビ';

  @override
  String get layoutSideNav => 'サイドナビ';

  @override
  String get layoutExpandable => '展開';

  @override
  String get headerOptions => 'ヘッダーオプション';

  @override
  String get controlAffinity => '選択ボタンの位置';

  @override
  String get defaultAffinity => '既定';

  @override
  String get leadingAffinity => '先頭';

  @override
  String get trailingAffinity => '末尾';

  @override
  String get leadingOption => '先頭ウィジェット';

  @override
  String get trailingOption => '末尾ウィジェット';

  @override
  String get centerTitleOption => 'タイトル中央寄せ';

  @override
  String get phonePopupBarTitle => 'ポップアップバー';

  @override
  String get phonePopupButtonTitle => 'ポップアップボタン';

  @override
  String get phoneDialogTitle => 'ダイアログ';

  @override
  String get phoneBottomSheetTitle => 'ボトムシート';

  @override
  String get tapBarHint => 'バーをタップしてセレクターを開く';

  @override
  String get openSelect => 'セレクターを開く';

  @override
  String get listSelect => 'リストセレクター';

  @override
  String get gridSelect => 'グリッドセレクター';

  @override
  String get wrapSelect => '折り返しセレクター';

  @override
  String get cascadingSelect => 'カスケードセレクター';

  @override
  String get tabNavSelect => 'タブナビセレクター';

  @override
  String get sideNavSelect => 'サイドナビセレクター';

  @override
  String get expandableSelect => '展開セレクター';

  @override
  String get resultPanelExpand => '展開';

  @override
  String get resultPanelCollapse => '折りたたむ';

  @override
  String get resultPanelTitle => 'コールバック結果';

  @override
  String get shareTooltip => 'リンクをコピー';

  @override
  String get linkCopied => 'リンクをクリップボードにコピーしました';
}
