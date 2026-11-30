# 278. First Bad Version 振り返り

## 使ったパターン
- 二分探索（35 と同じ「抜けたら `left`」の形）。配列ではなく、関数 `is_bad_version(番号)` で調べる
- good / bad が「good ... good bad ... bad」と **境目で1回だけ切り替わる** → 境目を二分探索で探せる
- `mid` が bad → 最初の bad は `mid` か、それより左 → `right = mid - 1`
- `mid` が good → 最初の bad は右 → `left = mid + 1`
- 抜けたとき: `left` より左はすべて good、`left` から右はすべて bad → `left` が最初の bad

## 計算量
| | 時間（is_bad_version を呼ぶ回数） | 空間 |
|---|---|---|
| 1 から順に調べる | O(n) ← n が約21億だと間に合わない | O(1) |
| 二分探索 | O(log n)（21億でも約31回） | O(1) |

## つまずいた点
- bad のときに `left = mid + 1` と、範囲を狭める **向きが逆** だった → 「答えは mid より左？右？」を毎回言葉にする

## 次に同じ問題を見たら
「ある所から先は全部 true」= 境目を二分探索。true なら左へ、false なら右へ。最後は `left`。
