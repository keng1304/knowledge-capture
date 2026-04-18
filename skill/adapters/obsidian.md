# Adapter: Obsidian

Obsidian 本質是一個有特定慣例的 markdown 資料夾，所以這 adapter = 「把檔案寫到使用者的 vault 指定資料夾」。

## 流程

### 1. 確認 vault 路徑
已在 Step 2 偵測（常見 `~/Documents/Obsidian/`）。
若使用者有多個 vault，問他要存哪個。

### 2. 確認子資料夾

問使用者：

```
要存到 vault 哪個資料夾？
偵測到你有這些資料夾（按最近修改排序前 5 個）：
- 06-Inbox/
- 01-影像事業/
- 04-HIVE基礎設施/
- ...

或告訴我新路徑（我會建立）。
```

**優先建議 `06-Inbox/` 或 `Inbox/` 資料夾**（若存在）— 對齊 PARA / Zettelkasten 慣例：新知識先進 Inbox，晚點整理。

### 3. 寫檔

檔名：`YYYY-MM-DD-{slug}.md`（slug 取 topic 前 20 字）

內容用 [templates/note_template.md](../templates/note_template.md) 的 schema。

frontmatter 對齊 Obsidian Properties 慣例：

```yaml
---
created: "YYYY-MM-DD"
captured: "YYYY-MM-DD HH:mm"
source: claude-conversation
topic: "{主題}"
tags: [tag1, tag2]
confidence: low  # Obsidian 用戶常用的 保鮮標記
---
```

### 4. Backlink 建議

若對話中提到既有筆記（例如使用者說「跟上次那篇 XXX 有關」），在結尾加 `[[XXX]]` 連結。
不要腦補 backlink —— 使用者沒明說就不加。

## 成功回報

```
✓ 已存到 Obsidian
  路徑：{vault}/{folder}/{filename}
  
Obsidian 打開 vault 應該就看得到（在 {folder} 資料夾）。
```
