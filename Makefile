# agent-learning/Makefile

.PHONY: start update create config list help

## 啟動 Claude Code（進入互動模式）
start:
	claude .

## 快速執行 /update（非互動，適合排程）
update:
	claude -p "$$(cat .claude/commands/update.md)"

## 快速出題（非互動模式，預設 10 題）
create:
	claude -p "$$(cat .claude/commands/create.md) 出 10 題，平均分配各題型。"

## 查看設定
config:
	@cat type.json

## 列出輸出資料夾
list:
	@echo "=== 已出題紀錄 ==="
	@ls -lt output/ 2>/dev/null || echo "（尚無紀錄）"

## 顯示說明
help:
	@echo ""
	@echo "agent-learning 出題 Agent"
	@echo "========================="
	@echo "  make start    進入 Claude Code 互動模式（推薦）"
	@echo "  make update   同步 slides，更新 feature"
	@echo "  make create   快速出題（預設 10 題）"
	@echo "  make config   查看 type.json 設定"
	@echo "  make list     列出所有出題紀錄"
	@echo ""
	@echo "進入互動模式後可用的 slash commands："
	@echo "  /update   同步 slides"
	@echo "  /create   互動式出題（可自訂題數）"
	@echo "  /config   修改出題設定"
	@echo "  /list     查看出題紀錄"
	@echo ""
