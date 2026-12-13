# SSH で入ってみよう

Docker イメージを pull して起動し、SSH でログインしてみよう。
ログインしたら FLAG を見つけよう。

- イメージ: `noriko3/nonchan-001-ssh:latest`
- ユーザー名: `player` / パスワード: `nonchan`
- FLAG 形式: `NONCHAN{...}`

```sh
docker pull noriko3/nonchan-001-ssh:latest
docker run -d --rm --name nonchan001 -p 2222:22 noriko3/nonchan-001-ssh:latest
ssh -p 2222 player@localhost
```

## 後片付け

解き終わったらコンテナを止める（`--rm` 付きで起動しているので、止めると自動で削除される）。

```sh
docker stop nonchan001     # すぐ止めたいときは docker kill nonchan001
docker rmi noriko3/nonchan-001-ssh:latest   # イメージも消すなら
```

`ssh` の接続記録（known_hosts）を消すなら:

```sh
ssh-keygen -R '[localhost]:2222'
```
