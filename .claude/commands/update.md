請執行 slide 同步更新流程：

**步驟 1：掃描 slides/**
列出 `./slides/` 內所有檔案（不含 `./slides/feature/` 子目錄）。
支援副檔名：`.pdf`, `.pptx`, `.md`, `.txt`

**步驟 2：比對現有 feature**
列出 `./slides/feature/` 內現有的 `slide_XXX.md` 檔案（不含 `_summary.md`）。

**步驟 3：處理新增 slide**
對每個在 slides/ 中存在、但 feature/ 中尚無對應檔案的 slide：
- 讀取該 slide 內容（逐頁）
- 在 `./slides/feature/` 建立 `slide_XXX.md`，格式如下：
  ```
  # Slide XXX — [標題]

  ## 重點條列
  - ...

  ## 關鍵術語
  - 術語：說明
  ```

**步驟 4：處理已刪除 slide**
對每個在 feature/ 中存在、但 slides/ 中已不存在的對應 slide，刪除該 feature 檔案，並回報哪些被刪除。

**步驟 5：更新 _summary.md**
重新產生 `./slides/feature/_summary.md`，格式如下：
```
# Slide Summary（更新時間：YYYY-MM-DD HH:MM）

## 章節結構
[列出 slide 的主要章節]

## 核心概念清單
- 概念 1
- 概念 2

## 各頁重點一覽
| 頁碼 | 標題 | 核心重點 |
|------|------|----------|
| 001  | ...  | ...      |
```

完成後回報：新增幾個 feature、刪除幾個、_summary.md 已更新。
