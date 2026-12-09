# nib-works

生成AIを使ったページ漫画制作ワークフロー。

## 開発環境

Node.js と pnpm のバージョンは [mise](https://mise.jdx.dev/) で管理する(`mise.toml`)。
MySQL・Flyway・tbls は Docker で動かし、バージョンは `compose.yaml` のイメージで管理する。Docker(Compose v2)を別途入れておくこと。

```bash
mise install
pnpm install
```

## よく使うコマンド

| コマンド         | 内容                                   |
| ---------------- | -------------------------------------- |
| `pnpm check`     | Biome でフォーマットとリントを確認する |
| `pnpm check:fix` | Biome で自動修正する                   |
| `pnpm format`    | フォーマットだけ適用する               |
| `pnpm lint`      | リントだけ実行する                     |
| `pnpm check:ci`  | CI と同じ確認(書き込みなし)            |

## データベース

ローカルの MySQL は `127.0.0.1:13306`(DB・ユーザー・パスワードはすべて `nib_works`)。

| コマンド              | 内容                                                                            |
| --------------------- | ------------------------------------------------------------------------------- |
| `mise run db:up`      | MySQL を起動する                                                                |
| `mise run db:migrate` | `db/migrations/` のマイグレーションを Flyway で適用し、テーブル定義書を更新する |
| `mise run db:info`    | マイグレーションの適用状況を表示する                                            |
| `mise run db:doc`     | tbls でテーブル定義書と ER 図を `docs/db/` に生成する                           |
| `mise run db:down`    | コンテナを停止する(データは残る)                                                |
| `mise run db:reset`   | コンテナとデータを削除する                                                      |

テーブルを変えるときは `db/migrations/` に新しいマイグレーション(`V1__init.sql`、`V2__add_xxx.sql` のように番号を上げる)を足す。適用済みのマイグレーションは書き換えない。

## 依存関係の更新

Dependabot が毎週月曜に npm パッケージ、GitHub Actions、`compose.yaml` のイメージの更新 PR を出す(`.github/dependabot.yml`)。
`mise.toml` のツールは Dependabot の対象外なので、`mise outdated` で確認して手で上げる。
