# ブラウザには見えない

前任者が社内用のWebサーバーを構築していました。

引き継ぎ資料には一言だけ書かれています。

「ブラウザで見えているものがすべてではありません」

フラグを探してください。

- イメージ: `noriko3/nonchan-003-http:latest`
- 接続先: `http://localhost:10417/`
- FLAG 形式: `NONCHAN{...}`

```sh
docker pull noriko3/nonchan-003-http:latest
docker run -d --rm --name nonchan003 -p 127.0.0.1:10417:10417 noriko3/nonchan-003-http:latest
```

ブラウザか `curl` で `http://localhost:10417/` にアクセスしてください。

## 後片付け

```sh
docker stop nonchan003     # すぐ止めたいときは docker kill nonchan003
docker rmi noriko3/nonchan-003-http:latest   # イメージも消すなら
```
