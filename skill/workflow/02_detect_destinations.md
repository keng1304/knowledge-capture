# Step 2 — 偵測可用目的地

掃使用者環境看哪些目的地可用，排序後呈現。

## 偵測項目（按順序）

### 1. Notion MCP
檢查：當前對話的工具列表裡是否有 `mcp__*notion*` 或 `mcp__*__notion-*` 開頭的工具。

若有：代表使用者已裝 Notion MCP connector，可直接寫入。
若無：不列為選項（避免誤導使用者「以為可以」但其實要額外設定）。

### 2. Obsidian vault
檢查下列路徑（依序）是否存在且為目錄：
- `$HOME/Documents/Obsidian/`
- `$HOME/Obsidian/`
- `$HOME/obsidian/`
- `$HOME/Documents/obsidian/`

用 bash 或類似的方式：
```bash
for p in "$HOME/Documents/Obsidian" "$HOME/Obsidian" "$HOME/obsidian"; do
  [ -d "$p" ] && echo "$p" && break
done
```

若找到，列為選項並顯示路徑。

### 3. 本地 Inbox（`~/Inbox/`）
檢查 `$HOME/Inbox/` 是否存在。
不存在時仍列為選項，但標註「首次會自動建立」。

### 4. 其他
永遠提供「其他路徑（告訴我）」讓使用者自訂。

## 呈現順序

按**使用者偏好推測**的可能性排序：
1. Notion（如果有連 MCP 通常是主力）
2. Obsidian（如果找到 vault 通常是知識庫主力）
3. `~/Inbox/`（預設 fallback）
4. 其他

## 對話範本

```
存到哪？

1. Notion（已連線）
2. Obsidian（~/Documents/Obsidian/）
3. 本地 markdown（~/Inbox/，首次會自動建立）
4. 其他路徑（告訴我）
```

## 特殊情況

**只偵測到一個目的地**：
不用問，直接寫入但明確告知：「存到 ~/Inbox/ 了」。

**Notion 偵測到但沒指定 database/page**：
列為選項但要在寫入前再問一次「Notion 裡要存哪個 page 或 database？」。

**使用者指定了具體位置**：
（例如「存到 Obsidian 的 06-Inbox」）跳過詢問直接寫入。
