# Step 3 — 寫入目的地

使用者選了目的地後，呼叫對應 adapter。

## 路由表

| 使用者選 | 去讀 |
|---|---|
| Notion | [adapters/notion.md](../adapters/notion.md) |
| Obsidian | [adapters/obsidian.md](../adapters/obsidian.md) |
| 本地 markdown | [adapters/local_markdown.md](../adapters/local_markdown.md) |
| 其他路徑 | 沿用 local_markdown.md 但用使用者提供的路徑 |

## 失敗處理

任何 adapter 寫入失敗時：
1. 告知使用者原因（e.g.「Notion MCP 呼叫失敗：{error}」）
2. 詢問：「要我改存到本地 `~/Inbox/` 嗎？」
3. 同意 → 走 local_markdown.md
4. 不要靜默切換目的地

## 成功回報

固定格式：

```
✓ 已存到 {destination}
  路徑 / 連結：{path_or_url}

下次要找這個結論的話，搜「{topic}」就會找到。
```

## 檔名規則（本地 / Obsidian）

`YYYY-MM-DD-{slug}.md`

- `slug`：取 topic 前 20 字，替換空白為 `-`，移除標點
- 範例：`2026-04-19-漏斗設計-下一季影像事業.md`

如同名檔案存在，加後綴 `-v2` / `-v3`。

## 批次提醒

若使用者在同一對話內多次呼叫 `knowledge-capture`，每次都是**新檔案**（不累加到同一個 note），確保每次歸檔的都是「當下想存的那段」而非全對話。

若使用者明確說「繼續補到剛剛那篇」，則讀既有檔附加一段 `## 續記 YYYY-MM-DD HH:mm` 區塊。
