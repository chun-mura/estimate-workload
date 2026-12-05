# 変更履歴

このファイルには、プロジェクトにおける主な変更を記録します。

形式は [Keep a Changelog](https://keepachangelog.com/en/1.0.0/) に基づいています。

## [Unreleased]

## [0.15.0] - 2026-12-05

### 削除

- Codex 対応を削除した（`.codex/agents/`、`scripts/generate-codex-agents.py`、`scripts/install-codex-agents.sh`、そのテストと CI の段、README の節）。aidd を Claude Code 専用にしたのに合わせ、このプラグインも Claude Code だけを対象にする。
- 完了した実装計画（`docs/superpowers/plans/`）と、`.gitignore` の対象なのに追跡されていた `.superpowers/sdd/` の作業報告を削除した。内容は git の履歴に残る。

### 変更

- README に、作業が終わったら `/estimate:record` で実績を記録する運用と、補正が効き始める件数を書いた。記録と較正の仕組みは変えていない。
- 退役した stdd への案内（`/stdd:test-design`）を `/aidd:test-perspectives` の導出表に置き換えた。
- プラグインバージョンを `0.15.0` に更新した。

## [0.14.0] - 2026-10-28

### 追加

- Codex 用の custom agent TOML を `.codex/agents/` に置いた。正本は既存の `agents/*.md` で、`scripts/generate-codex-agents.py` が必須3キー (`name` / `description` / `developer_instructions`) だけを出す。spawn 名は `estimate-spec-analyzer` / `estimate-code-analyzer`。Codex のプラグイン導入では TOML は届かないので、`scripts/install-codex-agents.sh` が `~/.codex/agents/`（`--project` なら今のリポ）へコピーする。`--check` が未導入と正本とのずれを見る。

### 変更

- プラグインバージョンを `0.14.0` に更新した。

## [0.13.0] - 2026-10-15

### 追加

- `update-actual` に `--actual-basis tracked|recalled` を追加し、実績の出どころを履歴の `actual_basis` に記録するようにした（任意の項目。スキーマのバージョンは変えない）。
- `calibration` の学習済み AI 係数に `untracked_count`（記録に基づかない実績の件数。旧レコードを含む）を追加した。`pipeline` の `ai_factor` にも引き継ぎ、レポートでは参考値として示す。
- `/estimate:record` で実績の出どころを尋ね、記録に基づく実績を勧めるようにした。AI の使用は作業の難しさで決めず交互に割り当てるよう、注意も加えた。

### 変更

- プラグインバージョンを `0.13.0` に更新した。

## [0.12.0] - 2026-10-15

### 追加

- AI支援見積もりの感度の幅を追加した。既定係数を使うタスクが残っている間は、`pipeline` が楽観・中央・保守の3本の合計（`ai_sensitivity`）を返し、レポートのサマリに載せる。learned の係数は固定し、AI支援と同じ seed で計算する。

### 変更

- docs の既定係数を 0.50 から 0.60 に変えた。McKinsey の「約半分」はコードのドキュメントに限った値で、このカテゴリには仕様書やテスト計画も入るため、文章作成の RCT（Noy & Zhang 2023）に合わせた。
- プラグインバージョンを `0.12.0` に更新した。

## [0.11.0] - 2026-10-15

### 追加

- `/estimate:new` は QA 工数を既定で含め、別途見積もる場合またはスコープ外とする場合は `--no-qa` で明示的に除外できるようにした。
- O/M/P の粒度診断（`granularity_warnings`）と、単位・タスク分割に関する警告を追加した。
- v3 履歴の `run_context`（比較キー、前提、除外範囲など）を保存し、v2 履歴との後方互換を維持した。
- `compare-runs` と `/estimate:new --compare-to` による再見積もり比較、30%乖離時の照合ゲート、楽観・標準・悲観シナリオを追加した。
- 人が実行する検証作業のカテゴリ `manual-verification`（AI支援の既定係数 1.00）を追加した。QA既定活動のうち、結合環境での機能検証、結合・E2E・回帰テスト、不具合の検証・再テストはこのカテゴリに、テスト計画とテストケース作成は `docs` に分類する。

### 変更

- AI支援の既定係数を、実験室の上限値ではなく実務の研究（Google の RCT、Cui et al.、METR 2026）に合わせた。backend-api と frontend-ui は 0.80、test-only は 0.70、db-migration は 0.85、infra は 0.90 に変えた（docs は 0.50 のまま）。
- プラグインバージョンを `0.11.0` に更新した。

## [0.10.0] - 2026-07-22

### 変更

- プラグインバージョンを `0.10.0` に更新した。

## [0.8.1] - 2026-07-21

### 変更

- AI支援の既定係数を、公開エビデンス（Peng et al. 2023、McKinsey 2023、Cui et al. 2024、METR 2025）に合わせて引き上げた（docs/test 0.50、backend-api 0.55、frontend-ui 0.60、db-migration 0.75、infra 0.80）。相対順位は維持し、cold-start の楽観バイアスを抑える。

## [0.8.0] - 2026-07-20

### 変更

- `estimation-methodology` を自動発火するスキルから `skills/new/references/methodology.md` へ移し、`/estimate:new` が必要時に明示読込する構成へ変更した。分類体系と AI 支援係数も同じ references 配下へ集約した。
- `/estimate:new` の economy モード定型文を reference へ移し、実行契約を保ったまま本文を圧縮した。

## [0.7.1] - 2026-07-19

### 変更

- README、変更履歴、計算スクリプトのコメント／docstring、テストコメントを日本語化した。

## [0.7.0] - 2026-07-19

### 変更

- WBS のタスク名を日本語かつ動詞始まりで生成するようにした。対象を明確にする API、フレームワーク、ファイル、スキーマなどの技術識別子は維持する。

## [0.6.0] - 2026-07-19

### 追加

- `/estimate:new` が詳細設計の入力ファイル名から `a-ar-001` のような ID を導出できるようにした（`--id` の指定も可能）。生成した見積もりレポートのファイル名には ID をちょうど1回含める。

## [0.5.0] - 2026-07-19

### 追加

- AI支援表示を `/estimate:new` の `--ai-view` / `--no-ai-view` で明示できるようにした。

## [0.4.0] - 2026-07-18

### 変更

- economy モードのコード影響に関する注意事項は、コードに影響する WBS タスクを特定した後にのみ適用することを明確化した。

### 削除

- 機械可読な run-summary JSON ファイル、そのサイズ分類、`run-summary` 計算コマンドを削除した。`.estimate/history.jsonl` を唯一の永続的な見積もり成果物とした。
- 見積もりレポート内の従来型・AI支援の重複した合計表を削除した。合計はサマリ表に1回だけ表示する。
- 通常は省略する任意の実例リファレンスを削除した。

### 追加

- README のバージョニング節に、`scripts/`、`skills/`、`agents/` の変更時は同じコミットまたは PR で `plugin.json` の `version` 更新と CHANGELOG への記載が必要であることを記載した。初期スキャフォールド以降、複数の挙動変更を経ても `version` は `0.1.0` のままであり、キャッシュ済みの 0.1.0 は、すでに上流で修正されていた点見積もり式を使い続けていた。

## [0.3.0] - 2026-07-18

### 追加

- `/estimate:new` に `quality` と `economy` の分析モードを追加した。どちらも関連タスク群を一度だけ分析する。quality は仕様・コードベース分析を利用し、economy は仕様分析のみを利用して必須のコード影響注意事項を記録する。
- run-summary スキーマ v3 に `analysis.mode` と `analysis.agents` を記録し、各新規見積もりの証拠範囲を機械可読にした。

## [0.2.0] - 2026-07-18

### 追加

- 実行サマリに、標本分布、試行回数、相関、1人日あたりの時間、各ビューが使用した seed を記録し、同じ実行を正確に再現できるようにした。`simulate` は seed 未指定時にも seed を決定して返す。従来は seed のない実行をサマリから再現できなかった。run-summary の `schema_version` を 2 に更新した。
- 実行サマリに時間合計とともに `p50_days` / `p80_days` を永続化し、人日換算を手計算せず計算スクリプト経由で行えるようにした。

### 修正

- `/estimate:new` が生成するレポートの構造を `skills/new/references/report-template.md` による固定形式へ統一した。節順、見出し、WBS 表の列が実行ごとに変わらず、レポートを比較・解析できる。
- WBS の履歴ID列には `pipeline` が返す完全なタスク ID をそのまま入れるようにした。省略 ID（`01`、`-01`、スラッグのみ）は、`update-actual --id` に直接渡す `/estimate:record` を失敗させていた。
- `pipeline` が `run_id` を返さない場合、`/estimate:new` はレポートを書き込まないようにした。手計算の合計と存在しない `.estimate/runs/` パスを持つレポートを生成し得る経路を閉じた。

### 変更

- `/estimate:new` の実行あたりのトークン使用量を削減した。WBS 後の補正、両シミュレーション、履歴追記、実行サマリを、タスクリストを繰り返し直列化する5回の呼び出しではなく、単一ペイロードファイルによる `pipeline` の1回の呼び出しへ集約した。要件文書はメインコンテキストではなく spec-analyzer のみが読み、チャット出力はレポートへの短い案内とした。
- `reference-class` のアンカーを task/pert/actual/ai_assisted/tags に縮約し、既定の `max_anchors` を 5 から 3 に変更した。
- 両分析エージェントを `model: sonnet` に固定し、code-analyzer の読み取り範囲を変更の影響範囲に絞った。
- 点見積もりを、モンテカルロシミュレーションが標本を取る分布と一致する三角分布の平均 `(o+m+p)/3` として保存するようにした。履歴の `schema_version` を 2 に更新し、v1 レコードは警告付きでアンカーとキャリブレーションから除外する。
- `corrected_o` にも `corrected_m` と同じ比率補正を適用し、`corrected_m` を超えないようにした。
- 参照クラス補正の比率はタグ一致レコードを優先し、利用した母集団を `basis` として報告するようにした。
- O/P はパーセンタイルではなく、標本範囲のハード境界であることを明記した。

### 追加

- 参照クラス補正、従来型・AI支援シミュレーション（学習済み係数は指定した `default_factor` を上書き）、履歴追記、実行サマリを1回で実行する `pipeline` サブコマンドを追加した。履歴書き込み後に実行サマリが失敗した場合は、呼び出し全体を失敗させず `summary.error` として返す。
- `simulate` に、検証済み・既定値8の `hours_per_day` 入力と、出力の `p50_days` / `p80_days` を追加した。人日換算は手計算せず計算スクリプト経由で行う。
- 10件未満のレコードに基づく補正、キャリブレーション出力、学習済み AI支援係数に `low_sample: true` フラグを追加した。
- `reference-class` における `min_records` / `max_anchors` の検証を追加した。
- プラグイン更新と共有履歴ファイルのマージ時における run-id 衝突について README に記載した。
- `claude plugin validate --strict` を通すため、マーケットプレイスレベルの説明を追加した。

### 削除

- `run-summary` の未使用 `output_dir` ペイロードキーを削除した。サマリは常に履歴ファイルと同階層の `runs/` ディレクトリへ出力される。

## [0.1.0] - 2026-07-17

### 追加

- 見積もりにおける共通原因リスクの相関モデリング。
- 機械可読な見積もりサマリの永続化。
- 見積もり受付時の AI支援工数ビュー確認。
- モンテカルロシミュレーションのサブコマンドとパーセンタイルヘルパー。
- 寛容な履歴リーダーを備えた履歴追記サブコマンド。
- ロックとアトミックリライトを備えた実績更新サブコマンド。
- アンカーと比率補正のための参照クラスサブコマンド。
- キャリブレーションと配分のサブコマンド。
- 分類体系と AI係数を含む見積もり手法スキル。
- JSON 出力契約を持つ `spec-analyzer` と `code-analyzer` エージェント。
- `/estimate:new` のオーケストレーションスキル。
- `/estimate:record` の実績記録スキル。
- プラグインのマーケットプレイスマニフェスト。
- MIT ライセンス。

### 変更

- 旧 `commands/` ディレクトリから `skills/` レイアウトへ移行した。

### 修正

- パスエスケープを防ぐよう run-summary の出力パスを制限した。
- 負の配分を防ぐため `distribute` に最大剰余法を適用した。
- 最終レビューで判明した `corrected_o` の不変条件、`ai_assisted` の KeyError、追記ロック、エラー JSON の包括的な捕捉を修正した。
