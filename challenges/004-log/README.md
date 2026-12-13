# 退職したはずでは？

前任者は 2026-12-08 に退職し、それから数日が経ちました。

セキュリティ担当者から、昨夜、不審なSSHアクセスがあったとの連絡がありました。

どうやら前任者のアカウントが削除されていなかったようです。

ログを調査し、不審なアクセスによって作成されたファイルを特定してください。

- イメージ: `noriko3/nonchan-004-log:latest`
- ユーザー名: `player` / パスワード: `nonchan`
- FLAG 形式: `NONCHAN{...}`

```sh
docker pull noriko3/nonchan-004-log:latest
docker run -d --rm --name nonchan004 -p 2222:22 noriko3/nonchan-004-log:latest
ssh -p 2222 player@localhost
```

1問目・2問目のコンテナが `2222` を使っている間は起動できません。先に `docker stop nonchan001 nonchan002` してください。

## 後片付け

```sh
docker stop nonchan004     # すぐ止めたいときは docker kill nonchan004
docker rmi noriko3/nonchan-004-log:latest   # イメージも消すなら
ssh-keygen -R '[localhost]:2222'            # known_hosts の記録を消すなら
```
