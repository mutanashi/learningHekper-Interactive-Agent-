# agent-learning — 出題 Agent

## 快速開始

```bash
# 1. 把 slide 檔案放進 slides/
cp your_slides.pdf slides/

# 2. 進入 Claude Code
make start

# 3. 初始化 feature（第一次必做）
/update

# 4. 開始出題
/create
```

## Bash 執行規則
- 所有 bash 指令都用相對路徑，禁止使用絕對路徑
- 需要切換目錄時，一律用 cd ./子目錄
- 複合指令分開執行，不用 cd 絕對路徑; 指令 的組合
- 檔案操作一律以目前工作目錄（./）為基準

## 檔案說明

| 檔案 | 說明 |
|------|------|
| `CLAUDE.md` | Agent 角色與規則定義 |
| `type.json` | 出題設定（語言、題型、格式） |
| `slides/` | 放原始 slide 教材 |
| `slides/feature/` | 自動生成的重點摘要 |
| `output/` | 每次出題的結果 |
| `.claude/commands/` | Slash commands 定義 |

## type.json 設定範例

```json
{
  "file_type": "txt",
  "language": "english",
  "question_types": ["multiple_choice", "fill_in_blank"]
}
```

### 可用選項
- `file_type`: `txt` | `md` | `json`
- `language`: `english` | `chinese` | `bilingual`
- `question_types`: `calculation` | `multiple_choice` | `fill_in_blank` | `essay`
