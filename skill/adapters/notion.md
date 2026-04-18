# Adapter: Notion

透過使用者已連線的 Notion MCP 寫入。

## 前提

- 使用者已在 Claude Code 裝 Notion connector
- 工具列表可見 `notion-create-pages` / `notion-fetch` / 類似命名
- 使用者提供目標位置（database ID 或 parent page ID / 名稱）

## 流程

### 1. 確認目標位置

若使用者沒預先指定：

```
Notion 裡要存在哪？
- 一個已存在的 database（請給 database 名稱或 URL）
- 一個 page 底下當 child page（請給 parent page 名稱或 URL）
- 或我幫你在最上層建一個「Inbox」page
```

若使用者只給名稱（不是 ID），先用 `notion-search` / `notion-fetch` 找出 ID。

### 2. 建頁面

呼叫建立 page 的工具（不同 connector 工具名可能不同，常見：`notion-create-pages`、`notion-create-page`、`notion-api__pages-create`）。

payload 大致：

```
{
  "parent": { "database_id": "{id}" }  # 或 "page_id": "{id}"
  "properties": {
    "Name": { "title": [{ "text": { "content": "{topic}" } }] },
    "Tags": { ... },  # 若 database 有 Tags 欄位
    "Captured": { "date": { "start": "{YYYY-MM-DD}" } }
  },
  "children": [
    { heading_1: "討論主題" },
    { paragraph: "{topic 一句話}" },
    { heading_1: "核心 takeaway" },
    { numbered_list_item: "{t1}" },
    ...
    { heading_1: "可遷移規則" },
    { bulleted_list_item: "{r1}" },
    ...
    { heading_1: "延伸問題" },
    { to_do: "{q1}", checked: false },
    ...
  ]
}
```

**每個工具的實際 schema 略有不同，以當前 MCP 工具的文件為準**。

### 3. 失敗降級

若 Notion MCP 呼叫失敗：
- 把原本要存的內容先存到 `~/Inbox/` 本地（見 `local_markdown.md`）
- 告知使用者：「Notion 寫入失敗：{error}，先存到本地 `~/Inbox/` 了。等 MCP 修好可以手動搬過去。」

## 不做的事

- 不幫使用者開 Notion connector（那是他自己要裝的）
- 不碰使用者已有 page 的內容（只新建）
- 不假設 database 有什麼欄位（只填 `Name`，其他欄位如 `Tags` / `Captured` 偵測有才填）
