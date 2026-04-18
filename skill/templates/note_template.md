# Note Template（統一 schema）

所有目的地用同一份 schema。Notion 走對應的 block 結構、Obsidian / local 直接用這份 markdown。

## Frontmatter

```yaml
---
captured: "YYYY-MM-DD HH:mm"
source: claude-conversation
topic: "一句話主題"
tags: [tag1, tag2]
confidence: low  # 首次存都是 low，之後使用者驗證過再改
---
```

## Body

```markdown
# 討論主題

一句話說明這段對話在討論什麼（等於 frontmatter.topic，重複一次方便閱讀）。

# 核心 takeaway

1. 第一個結論
2. 第二個結論
3. 第三個結論

# 可遷移規則

- 碰到 X 時可以套：做法 Y
- 若 Z 條件成立，優先考慮 W

# 延伸問題

- [ ] 第一個值得追的問題
- [ ] 第二個

# 原對話片段（可選）

> 引用 1-3 段關鍵對話，標註誰說的。
>
> ─ Claude：...
> ─ 使用者：...
```

## 可選區塊

若對話中有這些元素，可加：

### 相關連結
提到的 URL、工具、參考文件。

### 程式碼 / 指令
對話中出現的關鍵 snippet。

### 決策紀錄
若是決策型對話：「考慮 A/B/C，選 B，因為...」

## 原則

- **結構固定**：不要每篇都換樣子，之後 grep 找東西才穩
- **空區塊保留**：某欄位沒東西就留著 heading + `（無）`，而不是整段移除
- **引用精簡**：「原對話片段」最多 3 段，超過就失去 note 的「提煉」價值
