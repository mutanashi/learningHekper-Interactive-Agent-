請執行出題流程：

**步驟 1：前置檢查**
確認 `./slides/feature/_summary.md` 存在。若不存在，停止並提示：
「尚未建立 slide feature，請先執行 /update」

**步驟 2：讀取設定**
讀取 `./type.json`，取得：
- `file_type`（輸出副檔名）
- `language`（出題語言）
- `question_types`（題型清單）

若 type.json 不存在，使用預設值：`{"file_type":"txt","language":"english","question_types":["multiple_choice","fill_in_blank"]}`

**步驟 3：詢問題數**
詢問使用者：「請問要出幾題？（可指定各題型數量，或只輸入總數平均分配）」

等待使用者回答後繼續。

**步驟 4：建立輸出資料夾**
取當下時間，格式 `YYYYMMDDHHII`（年月日時分）。
建立資料夾：`./output/YYYYMMDDHHII/`

**步驟 5：生成 format.md**
在輸出資料夾內建立 `format.md`：
```
# 出題紀錄

- 建立時間：YYYY-MM-DD HH:MM
- 語言：[language]
- 輸出格式：[file_type]
- 題型與題數：
  - 選擇題：X 題
  - 填空題：X 題
  - 計算題：X 題
  - 申論題：X 題
- 素材來源：./slides/feature/_summary.md
```

**步驟 6：生成題目**
依據 `./slides/feature/_summary.md` 內容，按題型產出題目。

格式規範：
- **選擇題（multiple_choice）**：
  ```
  Q1. [題目]
  A) ...  B) ...  C) ...  D) ...
  ```
- **填空題（fill_in_blank）**：
  ```
  Q1. [句子，空格以 ______ 表示]
  ```
- **計算題（calculation）**：
  ```
  Q1. [題目說明，給定條件]
  ```
- **申論題（essay）**：
  ```
  Q1. [題目]（建議作答 200-300 字）
  ```

將所有題目（**不含答案**）存至 `./output/YYYYMMDDHHII/questions.[file_type]`

**步驟 7：生成解答**
每題附上完整解答：
- 選擇題：正確選項 + 一句說明
- 填空題：正確填入詞彙 + 一句說明
- 計算題：完整解題步驟
- 申論題：評分要點 3-5 條

將解答存至 `./output/YYYYMMDDHHII/answers.[file_type]`

**步驟 8：完成回報**
回報：「已建立 ./output/YYYYMMDDHHII/，共 X 題（各題型分布）。」
