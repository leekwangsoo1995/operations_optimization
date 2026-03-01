# 5分デモ台本

## 0:00 - 0:45 課題の共有

1. `legacy/manual_parameter_sheet.csv`を見せる
2. `legacy/change_history.csv`を見せる

話すこと:

- 本番サーバーの設定変更が入っても、Excelが追随せずズレる
- 変更履歴も手入力なので、空欄や記載漏れが出る
- この状態で複数台展開すると、横展開ミスが起きる

## 0:45 - 2:00 コーディングエージェントで変更を作る

1. `inventories/demo/group_vars/all.yml`を開く
2. `docs/change_history.md`を開く
3. 「ここが単一の正本。コーディングエージェントにはこの2ファイルを更新させる」と説明する
4. `request_timeout_ms`は「APIのタイムアウト時間」だと補足する

コーディングエージェントへの指示例:

```text
inventories/demo/group_vars/all.yml のタイムアウト時間（request_timeout_ms）を 1500 に変更して、
change_record.ticket_id を TICKET-1423 に更新し、
docs/change_history.md に変更理由を1行追記して。
```

見せたいポイント:

- パラメータ値と履歴が同時に更新される
- 変更箇所がGit差分で残るので、Excelの転記が不要になる

## 2:00 - 3:15 複数台への横展開を見せる

1. `make render`を実行する
2. `artifacts/candidate_configs/`配下のファイルが3台分生成されると説明する

話すこと:

- 1つのYAML変更から、3台分の設定ファイルを自動生成できる
- 手作業コピーではなく、同じテンプレートから出るので不整合が減る

## 3:15 - 4:15 差分確認を見せる

1. `make drift`を実行する
2. `mock_servers/`との差分が出ることを見せる
3. 続けて`make dry-run`を実行する

話すこと:

- どのサーバーがズレているかを機械的に判定できる
- `--check --diff`で本番反映前に差分確認できる
- 「人の目だけで差分確認」が不要になる

## 4:15 - 5:00 締め

最後にこうまとめると伝わりやすいです。

- コーディングエージェント: 変更指示を自然言語から、設定YAMLと履歴に反映
- Ansible: 複数台へ同じルールで展開し、差分を事前確認
- Git: いつ、誰が、何を変えたかを証跡として残す

## コマンドを実行しない場合の代替

Ansibleをその場で動かさない場合は、`playbooks/rollout.yml`を開いて次の一言で十分です。

「実運用ではこのPlaybookを`--check --diff`で実行し、本番前に全台の差分を自動確認します」
