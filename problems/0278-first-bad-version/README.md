# 278. First Bad Version

- 難易度: Easy
- リンク: https://leetcode.com/problems/first-bad-version/

## 問題（要約）
製品のバージョンが `1, 2, ..., n` と並んでいる。あるバージョンで不具合が入り、**それ以降のバージョンはすべて不具合あり**（bad）になっている。

```
バージョン: 1    2    3    4    5
状態:      good good good bad  bad   ← 最初の bad は 4
```

`is_bad_version(version)` を呼ぶと、そのバージョンが bad なら `true`、good なら `false` が返る（この関数は用意されている）。

**最初の bad のバージョン番号** を返す。ただし `is_bad_version` を呼ぶ回数は **できるだけ少なく** すること（テストで呼んだ回数を数えている）。

## 例
```
入力: n = 5（最初の bad は 4）
出力: 4
説明: is_bad_version(3) → false
      is_bad_version(5) → true
      is_bad_version(4) → true   → 4 が最初の bad
```
```
入力: n = 1（最初の bad は 1）
出力: 1
```

## 制約
- `1 <= bad <= n <= 2^31 - 1`
- bad のバージョンは必ず1つ以上ある
