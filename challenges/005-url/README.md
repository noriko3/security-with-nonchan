# 同じ道のはずなのに

前任者が構築したWebシステムがあります。

管理画面には認証が設定されているので、セキュリティ上の問題はないとのことです。

しかし、本当にそうでしょうか？

URLの解釈に関する問題を解き、フラグを取得してください。

- 接続先: `http://localhost:10418/`
- 使用ツール: ブラウザ、`curl`
- FLAG 形式: `NONCHAN{...}`
- この問題はチャレンジ問題です。

## 起動

このディレクトリ（`compose.yaml` がある場所）で実行します。

```sh
docker compose pull
docker compose up -d
```

ブラウザか `curl` で `http://localhost:10418/` にアクセスしてください。

## 後片付け

```sh
docker compose down
docker rmi noriko3/nonchan-005-web:latest noriko3/nonchan-005-app:latest   # イメージも消すなら
```
