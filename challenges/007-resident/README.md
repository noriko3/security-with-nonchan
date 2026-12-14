# 見覚えのない住人

前任者から引き継いだサーバーで、引き継ぎ資料に載っていないサービスが動いているようです。

「このサーバーの中からしか使えないし、APIキーも必要やから大丈夫！」とのこと。

SSHでログインして、見覚えのないサービスからフラグを取得してください。

- イメージ: `noriko3/nonchan-007-resident:latest`
- ユーザー名: `player` / パスワード: `nonchan`
- FLAG 形式: `NONCHAN{...}`

## 起動

第1・2・4・6問と同じSSHのポート（`2222`）を使います。起動中のSSH問題があれば、先に止めてください（第6問なら `docker stop nonchan006`）。

```sh
docker pull noriko3/nonchan-007-resident:latest
docker run -d --rm --name nonchan007 -p 127.0.0.1:2222:22 noriko3/nonchan-007-resident:latest
ssh -p 2222 player@localhost
```

調査は、すべて、SSHでログインした先で行います。

## 後片付け

`exit` で手元の端末に戻って、次を実行します。

```sh
docker stop nonchan007     # コンテナは停止すると自動で削除されます
docker rmi noriko3/nonchan-007-resident:latest   # イメージも消すなら
```

最初からやり直したいときは、`docker run` と `ssh` をもう一度実行してください。初期状態に戻ります。
問題を切り替えるときに、`known_hosts` を消す必要はありません。
