# 前任者の置き土産

前任者が退職しました。

引き継ぎ用のメモを自分のホームディレクトリに残しているそうです。

メモを探し、フラグを取得してください。

- イメージ: `noriko3/nonchan-002-sudo:latest`
- ユーザー名: `player` / パスワード: `nonchan`
- FLAG 形式: `NONCHAN{...}`

```sh
docker pull noriko3/nonchan-002-sudo:latest
docker run -d --rm --name nonchan002 -p 2222:22 noriko3/nonchan-002-sudo:latest
ssh -p 2222 player@localhost
```

## 後片付け

```sh
docker stop nonchan002     # すぐ止めたいときは docker kill nonchan002
docker rmi noriko3/nonchan-002-sudo:latest   # イメージも消すなら
ssh-keygen -R '[localhost]:2222'             # known_hosts の記録を消すなら
```

1問目のコンテナが `2222` を使っている間は起動できません。先に `docker stop nonchan001` してください。
