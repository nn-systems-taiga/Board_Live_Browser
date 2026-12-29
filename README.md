# Board_Live_Browser（BLB）

表示中のWebページに、レイヤー式の描画ボードを重ねるWindows向けツールです。
1つのウィンドウで「ボード」と「ブラウザ」を切り替えて使います。
ボードに描いている間も、背面のサイト（AIチャットなど）は動き続けます。

> **本ソフトウェアは独自ライセンス（[LICENSE](./LICENSE)）のもとで公開しています。**
> 商用利用は許可していますが、改変・再配布には制限があります。
> **ご利用前に必ず [LICENSE](./LICENSE) の全文をお読みください。**
> This software is distributed under a custom license. Commercial use is permitted,
> but modification and redistribution are restricted.

## 主な機能
- ペン（筆圧対応）、消しゴム、レイヤー（最大100枚）
- 画像、図形、テキスト、定規、コンパス
- 手描きレイヤーの移動・拡大縮小・回転、範囲選択
- タッチの二本指操作
- ボードの保存と読込（.BLB）、画像としてコピー

## 必要なもの
- Windows
- Node.js
- Google Chrome または Microsoft Edge

npmパッケージのインストールは不要です。

## 使い方
1. 「Code → Download ZIP」から入手して展開します。
2. Node.jsがない場合は `Install_Node.bat` を実行します。
3. `Start_BLB.bat` を実行します（Edgeを優先する場合は `Start_BLB.bat edge`）。
4. 右上の「設定」で、最初に開くURLを指定します。

操作方法は、画面右上の「ヘルプ」で確認できます。
ダウンロードしたバッチの実行時に、Windowsの警告が出る場合があります。
内容を確認してから実行してください。

### ブックマークから起動する（任意）
`Auto_Start_BLB_Server_Setting.bat` を実行し、
`http://127.0.0.1:8765/` をブックマークします。
Windowsのスタートアップに登録されます。
解除は `Auto_Start_BLB_Server_Release.bat` です。

## ご利用上の注意
- BLBは開いたWebページに自身の画面を組み込みます。サイトによっては表示が崩れます。
- サイト側が入力の動きを観測できる可能性があります。機密情報は描かないでください。
- ログイン情報と設定は `%TEMP%\Board_Live_Browser` に保存されます。Tempを掃除すると初期化されます。
- 自動保存はしません。.BLBファイルは暗号化されません。
- 新しいタブで開くリンクは、同じ画面で開きます。
- サーバ方式に認証はありません。同じPCのプログラムから起動と停止を要求できます。
- 会社の規定でリモートデバッグ、スタートアップ登録、ローカルサーバが禁止されている場合は、該当する機能を使わないでください。

## 免責事項
本ソフトウェアは無保証です。利用によって生じた損害について、作者は責任を負いません。
詳細は [LICENSE](./LICENSE) をご確認ください。

## お問い合わせ・不具合報告
不具合はIssueで報告できますが、対応はお約束できません。
Pull Requestは受け付けておりません。

## 開発について
AIの支援を受けて開発しました。ver0.0で開発完了とし、追加開発の予定はありません。

Google Chrome、Microsoft Edge、Windows、Node.jsは各権利者の商標です。
本ソフトウェアは各社の公式製品ではありません。
