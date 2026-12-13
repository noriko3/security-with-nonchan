#!/usr/bin/env bash
# 使い方: tools/new-challenge.sh <名前>   例: tools/new-challenge.sh sqli-login
# 次の連番を自動採番して、問題・解説の両リポジトリに雛形を作る
set -euo pipefail
root="$(cd "$(dirname "$0")/.." && pwd)"
wroot="$root/../security-with-nonchan-writeups"
name="${1:?名前を指定してください}"
last=$(ls "$root/challenges" | grep -E '^[0-9]{3}-' | sort | tail -1 | cut -c1-3 || true)
num=$(printf '%03d' $((10#${last:-0} + 1)))
id="$num-$name"
cp -r "$root/templates/challenge" "$root/challenges/$id"
sed -i "s/000-name/$id/" "$root/challenges/$id/challenge.yml"
mkdir -p "$wroot/challenges/$id"/{solve,assets}
cp "$wroot/templates/writeup.md" "$wroot/challenges/$id/writeup.md"
touch "$wroot/challenges/$id/flag.txt"
echo "created: $id"
