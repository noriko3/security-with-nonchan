# 履歴は語る

前任者（zennninsha）は、作業が終わるたびにターミナルの画面をきれいにしていたそうです。

「最後に `clear` してるから大丈夫！」

本当にそうでしょうか？

フラグを取得してください。

- イメージ: `noriko3/nonchan-006-history:latest`
- ユーザー名: `player` / パスワード: `nonchan`
- FLAG 形式: `NONCHAN{...}`

## 起動

第1・2・4問と同じポート（`2222`）を使います。起動中の SSH 問題があれば、先に止めてください（第4問なら `docker stop nonchan004`）。

```sh
docker pull noriko3/nonchan-006-history:latest
docker run -d --rm --name nonchan006 -p 127.0.0.1:2222:22 noriko3/nonchan-006-history:latest
ssh -p 2222 player@localhost
```

ユーザーを切り替えたあとは、`exit` で `player` に戻り、もう一度 `exit` で SSH 接続を終了します。
再接続するときは、同じ `ssh` コマンドを使います。

## 後片付け

```sh
docker stop nonchan006     # コンテナは停止すると自動で削除されます
docker rmi noriko3/nonchan-006-history:latest   # イメージも消すなら
```

最初からやり直したいときは、`docker run` と `ssh` をもう一度実行してください。初期状態に戻ります。
問題を切り替えるときに、`known_hosts` を消す必要はありません。
