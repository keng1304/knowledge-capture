# Changelog

## v1.0 — 2026-04-19

首版客戶可用版。

- Claude Code skill 本體（純 markdown + instructions，零 Python 依賴）
- 三種目的地：Notion（via MCP）、Obsidian、本地 `~/Inbox/`
- 統一 markdown schema + 目的地適配
- `install.sh` 只做 symlink，全平台可用（macOS / Linux / Windows WSL）
- 失敗降級：Notion 寫入失敗自動 fallback 到本地
