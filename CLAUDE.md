# 保有物件管理（hmworld-bukken）— Claude Code 引継ぎ書

令和8年12月18日、Claudeのアーティファクト（社内用）から移行。社内用のアーティファクトは R8.12.19 に削除（データの控えは作業フォルダの「控え」にある）。

## 構成
- 画面：`public/index.html`（1ファイル）。中身はアーティファクト版のコードをそのまま使い、先頭近くの「ログインと保存先」の部分だけ足している。そこで `claude.use('db')`（文書の読み書き）と `claude.use('downloads')`（Excel保存）を、Supabase とブラウザのファイル保存に置き換えている
- 保存先：支払い管理（hmworld-shiharai）と同じ Supabase プロジェクト `shiharai`（ID cegzoacrhqmyqlbalvda）の `bukken_docs` テーブル。1行＝1文書（`path` が場所、`data` が中身）。定義は `supabase/bukken_docs.sql`
  - `app/houses`（戸建・土地など58件、R8.12.18時点）、`app/inbox`、`bldgs/grandline`・`bldgs/kopo`・`bldgs/royal`（一棟物件）、`kpi/occ`（入居率）、`kpi/cf-<年>`・`kpi/cfp-<年>`（月次CF）、`pay/<年月>`
- ログイン：支払い管理と同じメールアドレス・パスワード。見るだけのアカウント（財務顧問 柳澤様）は入れない（DBでも読めない）
- 公開：Netlify プロジェクト `hmworld-bukken`。R8.12.19 公開、社長がログインして確認済み
  - R8.12.19 に GitHub（`yano-cell/hmworld-bukken` の main）とつないだ。main に push すると Netlify が自動で公開する（手でアップロードしない）
  - `netlify.toml` の ignore で、`public/` と `netlify.toml` が変わったときだけ公開する（引継ぎ書だけの変更ではビルドしない）

## 共有用（職人・スタッフ向け：住所・ナビ・写真・キーボックス・工事メモ）
- R8.12.19、現場管理アプリ（`yano-cell/hmworld-genba`）の「自社物件」に移した。一覧はこのアプリの `bukken_docs` から自動で作る（金額は出さない）
- キー・工事メモ・写真フォルダ・座標は `kyoyu/<物件id>` の行。現場管理で戸建の現況を変えると `app/inbox` の patches に入り、このアプリを開いたときに取り込まれる
- 現場管理は Netlify の環境変数 `BUKKEN_SB_KEY`（Supabase の secret キー「genba」）で読み書きする
- 古い共有用：アーティファクトは R8.12.19 に削除。Netlify `hmworld-bukken-kyoyu` は「現場管理アプリに移りました」の案内ページに置き換えた
- パスワード付きの古い社内用サイト（Netlify `hmworld-hoyu-bukken`）は R8.12.19 に削除（ページは作業フォルダの「控え」に保存）

## 現場管理の F 番号との対応（令和8年12月19日）
- この アプリの No.○ ＝ 現場管理の F○。物件を追加すると、現場管理を開いたときに F 現場が自動で増える（名前・住所・状況も合わせる。購入予定は入れない）
- 一棟物件にも No. を付けた（bldgs の `no`：グランドライン緑ヶ丘59・ロイヤルシャトー桃園60・コーポ一城61）。新しい物件の No. は戸建・一棟の通し番号（`nextNo`）
- 購入予定19件（No.36〜54）は R8.12.19 に削除。購入したら改めて登録する（控え：作業フォルダの `控え/claude-artifacts/保有物件管理/購入予定19件_削除前_20261219.json`）

## 注意
- このリポジトリは公開（PUBLIC）。物件の住所やキーボックス番号をファイルに書かない（データは Supabase に置く）
- 令和8年12月8日に上げた古い版（住所・キーボックス番号入り）はファイルからは消したが、Gitの履歴には残っている
- 移行前のHTMLとデータは `/Users/sumito/HMWORLDアプリ/控え/claude-artifacts/保有物件管理/`（Gitに入れない）

## 共通ルール
`../hmworld-hikitsugi/CLAUDE.md` の「依頼者と進め方」に従う。
