# Adapter: 本地 Markdown

最簡單的 fallback。純檔案系統，不依賴任何外部工具。

## 預設路徑

`$HOME/Inbox/`

首次使用時若不存在，自動建立：
```bash
mkdir -p "$HOME/Inbox"
```

## 檔名

`YYYY-MM-DD-{slug}.md`

- slug：取 topic 前 20 字，替換空白為 `-`，移除標點符號
- 範例：`2026-04-19-漏斗設計下一季影像事業.md`
- 同名檔存在則加 `-v2` / `-v3`

## 內容

用 [templates/note_template.md](../templates/note_template.md) 的 schema。

## 成功回報

```
✓ 已存到本地 markdown
  路徑：~/Inbox/{filename}
  
之後想回來看：
  Finder 開 ~/Inbox/
  或 cd ~/Inbox && ls
```

## 使用者指定其他路徑

當使用者在 Step 2 選「其他路徑」並提供（例如 `~/notes/` 或 `~/Documents/ideas/`）：
- 照寫到那個路徑
- 不存在就建立
- 檔名規則不變
