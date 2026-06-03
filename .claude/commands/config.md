請執行設定查看與修改流程：

**步驟 1：顯示目前設定**
讀取 `./type.json` 並以易讀格式顯示：
```
目前出題設定（type.json）：
- 輸出格式：[file_type]
- 出題語言：[language]
- 題型：[question_types 列表]
```

**步驟 2：詢問是否修改**
問：「是否要修改設定？（輸入 y 修改，其他鍵離開）」

若使用者選擇修改，逐一詢問：
1. 輸出格式？（txt / md / json，直接按 Enter 保持原值）
2. 出題語言？（english / chinese / bilingual，直接按 Enter 保持原值）
3. 題型？（可多選，空白分隔：calculation multiple_choice fill_in_blank essay，直接按 Enter 保持原值）

**步驟 3：儲存**
更新 `./type.json` 並回報「設定已儲存」。
