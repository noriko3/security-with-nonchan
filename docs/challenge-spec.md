# 問題の作り方

- 1問 = `challenges/<連番>-<名前>/` で完結させる。
- `dist/` は参加者に配るもの。`server/` は出題側のみ（接続先サーバーのソース等。不要なら作らない）。
- Docker イメージを pull させる形式の問題は、Dockerfile と build.sh を writeups 側の `docker/` に置く（問題リポジトリには置かない）。参加者向けにはイメージ名だけを `challenge.yml` の `image` に書く。
- flag を問題リポジトリにコミットしない。環境変数 `FLAG` で受け取る。
- 正解 flag と solver は writeups リポジトリの同名ディレクトリに置く。
- ヒントは、問題側の `challenge.yml` にはヒント3までを書く。全ヒント（4以降も含む）は writeups リポジトリの `writeup.md` の「ヒント（段階的に公開）」に書く。
- 配布イメージは linux/amd64 と linux/arm64 の両方に対応させる（writeups の `build.sh --push`）。
