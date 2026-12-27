# E-1 Terraform 検証手順・結果

## 実行場所

`terraform/envs/prod` を作業ディレクトリにします。

## 実行手順

```bash
cd terraform/envs/prod

# AWS Provider などを初期化する（AWS リソースは作成しない）
terraform init -backend=false

# terraform/ 配下の .tf ファイルの書式を確認する
cd ../..
terraform fmt -recursive -check

# 設定内容の整合性を確認する
cd envs/prod
terraform validate
```

`terraform validate` は設定ファイルの構文・型・参照関係などを確認します。AWS 上にリソースが作成できるか、設計値が正しいかまでは保証しません。

## 実行結果の記録

実行した環境で、各コマンドの実際の出力を確認して記録してください。未実行の結果を成功として記載しないでください。

| コマンド | 結果 | 実行結果・備考 |
|---|---|---|
| `terraform init -backend=false` | 未実行 | 実行後に成功／失敗と出力を記入 |
| `terraform fmt -recursive -check` | 未実行 | 実行後に成功／失敗と出力を記入 |
| `terraform validate` | 未実行 | 実行後に成功／失敗と出力を記入 |

## 補足

- `terraform.tfvars.example` は Git で共有するパラメータ例です。Terraform が自動読込するファイル名ではありません。
- 実際に値を渡して `plan` する場合は `-var-file="terraform.tfvars.example"` を指定できます。`plan` は任意であり、この課題の必須検証には含めていません。
- `terraform.tfvars` にコピーして使用する場合、その実ファイルは `.gitignore` により Git 管理対象外になります。
