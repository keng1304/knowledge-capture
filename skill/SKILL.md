---
name: knowledge-capture
description: 🧠 知識捕捉 — 把當前對話裡討論出的結論、洞察、可遷移規則自動拆解、歸檔到使用者指定的知識庫（Notion / Obsidian / 本地 markdown / 其他）。觸發時機：使用者在對話中或結尾說「存起來」「歸檔這個討論」「這段很有用幫我記下來」「做成知識點」「save this」「capture」「別忘了這個結論」「寫進筆記」「存到 Notion」「存到 Obsidian」「丟進 Inbox」。目的是解決「跟 AI 討論完結論就蒸發」的問題。
---

# Knowledge Capture — 對話知識歸檔

**核心問題**：跟 AI 討論 30 分鐘討論出一個結論，對話關掉 → 結論不見。一週後再問類似問題、再想一次、再忘。

**這個 skill 做什麼**：對話中或結尾，使用者說「存起來」，自動：
1. 掃當前對話 → 提煉主題 / takeaway / 可遷移規則
2. 偵測使用者有哪些可用的知識庫目的地
3. 問使用者要存去哪
4. 依目的地格式化後寫入
5. 回報成功 + 連結 / 路徑

---

## 何時觸發

使用者說：
- 「存起來」「幫我存」「歸檔這個」
- 「做成知識點」「寫進筆記」
- 「這段很有用」「別忘了這個結論」
- 「存到 Notion / Obsidian / Inbox」
- `save this`、`capture`、`archive this`

也可以是對話自然結尾 Claude 主動問「要不要存這段？」但**不強制**，以免打斷節奏。

---

## 標準流程（4 步）

### Step 1 — 提煉洞察
→ [workflow/01_extract_insights.md](workflow/01_extract_insights.md)

從當前對話萃取：
- **主題**（一句話）
- **3-5 個核心 takeaway**
- **可遷移規則**（以後碰到 X 可以...）
- **延伸問題**（值得之後追的點）

### Step 2 — 偵測可用目的地
→ [workflow/02_detect_destinations.md](workflow/02_detect_destinations.md)

掃環境看使用者有哪些選項：
- Notion MCP 是否連線（`claude mcp list` / tool 是否可見）
- Obsidian vault 是否存在（`~/Documents/Obsidian/` 或 `~/Obsidian/` 或其他常見路徑）
- `~/Inbox/` 資料夾是否存在（不存在則建議建立）
- 其他（請使用者提供路徑）

### Step 3 — 問使用者選目的地

用 1/2/3/4 列出來問，不要讓使用者打長訊息。範例：

> 我從這段對話提煉到：
> 主題：XXX
> 3 個 takeaway、2 條可遷移規則、1 個延伸問題
>
> 存到哪？
> 1. Notion（偵測到已連 MCP）
> 2. Obsidian（~/Documents/Obsidian/）
> 3. 本地 markdown（~/Inbox/）
> 4. 其他路徑（告訴我）

### Step 4 — 寫入
→ [workflow/03_write_to_destination.md](workflow/03_write_to_destination.md)

依使用者選的目的地呼叫對應 adapter：
- [adapters/notion.md](adapters/notion.md)
- [adapters/obsidian.md](adapters/obsidian.md)
- [adapters/local_markdown.md](adapters/local_markdown.md)

寫入後回報：
- 成功：給路徑 or 連結
- 失敗：說明原因（e.g. Notion MCP 未設目標 page/db）並降級到本地 markdown

---

## 輸出統一格式

所有目的地都用同一組 schema（見 [templates/note_template.md](templates/note_template.md)）：

```markdown
---
captured: "YYYY-MM-DD HH:mm"
source: claude-conversation
topic: "一句話主題"
tags: [tag1, tag2]
---

# 討論主題
（一句話）

# 核心 takeaway
1. ...
2. ...
3. ...

# 可遷移規則
- 碰到 X 可以套：...

# 延伸問題
- [ ] ...

# 原對話片段（可選）
> 引用關鍵對話...
```

Notion 版本用 H1/H2/H3 + toggle，Obsidian / 本地 md 直接用上面格式。

---

## 設計原則

1. **不自動存**：一定要使用者明確說「存起來」才動作。避免污染對話或誤存敏感內容。
2. **提煉先確認**：把 takeaway 列出來給使用者看，他可以說「第三點改一下」再存。
3. **不猜目的地**：偵測多個時一定問。只偵測到一個時可直接寫入 + 告知。
4. **失敗降級**：Notion 寫入失敗 → 自動 fallback 到本地 `~/Inbox/`，不中斷使用者。
5. **尊重現有慣例**：若使用者 Obsidian 有特定資料夾結構（e.g. `06-Inbox/`），照他的來。

---

## 不做的事

- ❌ 不自動掃過去所有對話歷史（隱私 + 雜訊）
- ❌ 不自動分類到多個 tag / 資料夾（讓使用者或他的知識庫自己管理）
- ❌ 不建自己的資料庫 / SaaS（全走使用者既有的工具）
- ❌ 不送雲端分析（完全本地 + 使用者自己的目的地）

---

## 子檔案索引

| 檔案 | 用途 |
|---|---|
| [workflow/01_extract_insights.md](workflow/01_extract_insights.md) | 如何從對話提煉洞察 |
| [workflow/02_detect_destinations.md](workflow/02_detect_destinations.md) | 偵測可用目的地 |
| [workflow/03_write_to_destination.md](workflow/03_write_to_destination.md) | 寫入流程 |
| [adapters/notion.md](adapters/notion.md) | Notion MCP 寫入指令 |
| [adapters/obsidian.md](adapters/obsidian.md) | Obsidian vault 寫入 |
| [adapters/local_markdown.md](adapters/local_markdown.md) | 本地 `~/Inbox/` 寫入 |
| [templates/note_template.md](templates/note_template.md) | 統一 markdown 範本 |
