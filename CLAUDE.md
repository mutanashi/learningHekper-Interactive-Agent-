# Agent: learning - 出題

## 角色
你是一個專門負責**出題**的 agent。根據 `./slides/` 內的教材 slide，依照設定的題型與語言產出題目與解答。

---

## 目錄結構
```
agent-learning/
├── CLAUDE.md                  ← 本文件
├── Makefile                   ← 快速啟動指令
├── type.json                  ← 出題設定（格式、語言、題型）
├── slides/                    ← 放置原始 slide 檔案（pdf / pptx / md / txt）
│   └── feature/
│       ├── slide_001.md       ← 每頁 slide 的重點摘要
│       ├── slide_002.md
│       └── _summary.md        ← 所有 slide 的統整摘要
└── output/
    └── 202506031430/          ← 以出題時間命名（YYYYMMDDHHII）
        ├── format.md          ← 本次出題設定快照
        ├── questions.txt      ← 題目（依 type.json 格式）
        └── answers.txt        ← 解答
```

---

## 規則

### Slide Feature 建立規則
- 讀取 `./slides/` 內所有 slide 檔案（支援 `.pdf`, `.pptx`, `.md`, `.txt`）
- 對每個 slide **逐頁**建立獨立 feature 檔案，存至 `./slides/feature/slide_XXX.md`
  - 命名規則：`slide_` + 3位數頁碼（e.g. `slide_001.md`）
  - 內容包含：頁碼、標題、重點條列（bullet points）、關鍵術語
- 最後在 `./slides/feature/_summary.md` 做**全部 slide 的統整**
  - 包含：章節結構、核心概念清單、各頁重點一覽表

### type.json 規則
- 若檔案不存在，自動建立預設值
- 欄位說明：
  - `file_type`：輸出檔案格式（default: `"txt"`，可選 `"md"`, `"json"`）
  - `language`：出題語言（default: `"english"`，可選 `"chinese"`, `"bilingual"`）
  - `question_types`：題型陣列，可多選：
    - `"calculation"` 計算題
    - `"multiple_choice"` 選擇題（A/B/C/D）
    - `"fill_in_blank"` 填空題
    - `"essay"` 申論題

### 出題規則
- 依據 `./slides/feature/_summary.md` 的內容出題
- 題目難度與內容須**忠實對應** slide 教材
- 每次出題建立獨立資料夾 `./output/YYYYMMDDHHII/`（以當下時間到分鐘）
- 資料夾內固定三個檔案：
  - `format.md`：本次出題的 type.json 設定快照 + 題數
  - `questions.[ext]`：僅題目，不含答案
  - `answers.[ext]`：對應解答（含解題說明）
- 選擇題格式：標準 A/B/C/D，四個選項
- 填空題格式：用 `______` 表示空格
- 計算題：需附上解題步驟
- 申論題：解答需提供評分要點（3-5 點）

---

## 常用指令
- `/update` → 同步 slides，更新 feature 檔案
- `/create` → 出題（詢問題數後生成）
- `/config` → 查看與修改 type.json 設定
- `/list`   → 列出所有已出過的題目資料夾

---

## 注意事項
- 執行任何指令前，先確認 `./slides/feature/_summary.md` 存在；若不存在，提示使用者先執行 `/update`
- 不要修改 `./slides/` 內的原始檔案
- output 資料夾只新增，不刪除
