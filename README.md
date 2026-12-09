# nib-works

生成AIを使ったページ漫画制作ワークフロー。

## 開発環境

ツールチェーン(Node.js / pnpm / Flyway / tbls)のバージョンは [mise](https://mise.jdx.dev/) で管理する。定義は `mise.toml`。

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
| `pnpm ci`        | CI と同じ確認(書き込みなし)            |

## 依存関係の更新

Dependabot が毎週月曜に npm パッケージと GitHub Actions の更新 PR を出す(`.github/dependabot.yml`)。
`mise.toml` のツールは Dependabot の対象外なので、`mise outdated` で確認して手で上げる。
