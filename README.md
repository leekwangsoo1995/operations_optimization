# コーディングエージェント + Ansible デモ

APIサーバーの設定変更デモ用たたき台です。

狙いは次の4点です。

- Excel管理のパラメータ表を、Git管理のYAMLに置き換える
- Ansibleで複数台へ同じ設定を横展開する
- 本番反映前に`--check --diff`で差分を機械的に確認する

## 用語

- `request_timeout_ms`: APIのタイムアウト時間（ミリ秒）
- `worker_processes`: アプリのワーカープロセス数
- `rate_limit_rps`: 1秒あたりのリクエスト上限

内部キー名はAnsibleの変数として英語のままにし、デモでは日本語の説明を添える構成にしています。

## ディレクトリ

- `legacy/`: いまの運用課題を見せるための旧来ファイル
- `inventories/`: Ansibleのインベントリと設定値
- `templates/`: サーバーに入る設定ファイルのテンプレート
- `playbooks/`: レンダリング、差分確認、反映の各Playbook
- `docs/`: 5分デモの台本

## デモで使うコマンド

```bash
make render
make drift
make dry-run
make apply
```

## コーディングエージェントへの指示例

```text
inventories/demo/group_vars/all.yml のタイムアウト時間（request_timeout_ms）を 1500 に変更して、
change_record.ticket_id を TICKET-1423 に更新し、
docs/change_history.md に変更理由を1行追記して。
```

コーディングエージェントが変更したあとに`make dry-run`を見せると、「変更指示 -> 複数台差分確認 -> 反映」の流れがつながります。
