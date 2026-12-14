<div align="center">

<img src="images/web/logo.png" alt="のんちゃんと学ぶ セキュリティ / Security with Nonchan" width="640">

**手を動かしながらセキュリティを学ぶ、ハンズオン形式の CTF 問題集**

</div>

---

## これは何？

「のんちゃんと学ぶ セキュリティ」は、Docker で動かせる小さな CTF（Capture The Flag）問題を集めた**学習用の教材**です。
各問題にひそむ「フラグ」（`NONCHAN{...}` の形の文字列）を見つけるのが目標です。
勉強会で少しずつ解いていくことを想定していますが、ひとりでも遊べます。

問題は「章」ごとにストーリーでまとめていきます。いまは **第1章「前任者の置き土産」**（20問程度の予定）を作っています。

> [!NOTE]
> この教材は、セキュリティのしくみを**守る側として**理解するためのものです。
> 出てくるテクニックは、自分が管理するこの練習環境の中だけで試してください。
> 許可なく他人のシステムに使うことはしないでください。

## ストーリー

### 第1章「前任者の置き土産」

```text
ある日、システムの管理を担当していた前任者が突然退職してしまった。
引き継ぎ資料はほとんど残されていない。
困り果てた担当者から、調査を依頼されたのんちゃん。
のんちゃん「とりあえず、ログインしてみよか」
```

あなたは、のんちゃんといっしょに、前任者が残したサーバーやシステムを調べていきます。
ログイン、権限、ログ、履歴、動いているサービス……前任者の「置き土産」の中から、フラグを見つけてください。

## 必要なもの

- Docker（`docker` コマンドと `docker compose`）
- `curl` が使えると便利です（Web 系の問題で使います）
- フラグの形式は `NONCHAN{...}` です

## 問題一覧（第1章「前任者の置き土産」）

| ID | 名前 | カテゴリ | 難易度 | 接続 |
|----|------|----------|--------|------|
| [001-ssh](challenges/001-ssh/) | SSH で入ってみよう | misc | ★☆☆☆☆ | SSH |
| [002-sudo](challenges/002-sudo/) | 前任者の置き土産 | misc | ★☆☆☆☆ | SSH |
| [003-http](challenges/003-http/) | ブラウザには見えない | web | ★☆☆☆☆ | HTTP |
| [004-log](challenges/004-log/) | 退職したはずでは？ | forensics | ★★★☆☆ | SSH |
| [005-url](challenges/005-url/) | 同じ道のはずなのに | web | ★★★★☆ | HTTP |
| [006-history](challenges/006-history/) | 履歴は語る | misc | ★★☆☆☆ | SSH |
| [007-resident](challenges/007-resident/) | 見覚えのない住人 | misc | ★★☆☆☆ | SSH |

各問題の遊び方は、それぞれのフォルダの `README.md` に書いてあります。

<div align="right">
<img src="images/web/nonchan-explain.png" alt="のんちゃん" width="150">
</div>

## 遊び方

問題には2つのタイプがあります。

### 1. Docker イメージを pull するタイプ（001〜004, 006, 007）

```sh
# 例: 001-ssh
docker pull noriko3/nonchan-001-ssh:latest
docker run -d --rm --name nonchan001 -p 2222:22 noriko3/nonchan-001-ssh:latest
ssh -p 2222 player@localhost        # パスワード: nonchan
```

接続情報（ユーザー名・ポートなど）は、各問題の `README.md` にあります。

### 2. docker compose で動かすタイプ（005）

```sh
cd challenges/005-url
docker compose pull
docker compose up -d
# ブラウザか curl で http://localhost:10418/ へ
```

遊び終わったら、各問題の「後片付け」に従ってコンテナを止めてください。

## 答え合わせ

見つけたフラグ（`NONCHAN{...}`）は、答え合わせサイトで確かめられます。

**https://security-with-nonchan-writeups-site.vercel.app/**

- 問題ごとに入力欄があります。合っていれば「正解！」と出ます。
- 結果は、このブラウザの中だけに保存されます（入力したフラグは保存しません）。
- 回数制限があるので、むやみに連続で送らないでください。

## ヒントと解説

- 各問題の `challenge.yml` に、最初のヒント（3つまで）が入っています。
- くわしいヒントと解き方（writeup）は、別リポジトリ **security-with-nonchan-writeups** にあります(今現在非公開)。自分で挑戦してから見るのがおすすめです。

## ディレクトリ構成

```
security-with-nonchan/
├── README.md              # このファイル
├── challenges/            # 問題（1問 = 1フォルダ）
│   ├── 001-ssh/
│   │   ├── challenge.yml  # 名前・カテゴリ・難易度・問題文・ヒント・配布物
│   │   └── README.md      # 参加者向けの遊び方
│   └── ...
├── docs/                  # 問題の作り方など
├── templates/             # 新しい問題の雛形
├── tools/                 # new-challenge.sh など
└── images/                # ロゴ・イラスト（原本）
    └── web/               # README などで表示する軽量版（縮小・減色）
```

フラグの正解や、サーバーのソース・Dockerfile は、この問題リポジトリには含めていません（解説リポジトリにあります）。

## ライセンス / クレジット

学習・勉強会での利用を目的とした教材です。イラストとキャラクター「のんちゃん」は本教材のためのものです。
