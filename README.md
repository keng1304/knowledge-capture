<p align="center">
  <img src="assets/banner.svg" alt="出口影像 · knowledge-capture" width="100%"/>
</p>

<p align="center">
  <a href="https://tzukaoltd.com"><b>tzukaoltd.com</b></a> ·
  <a href="https://tzukaoltd.com/links">服務入口</a> ·
  <a href="mailto:keng@tzukaoltd.com">keng@tzukaoltd.com</a>
</p>

---

# knowledge-capture

跟 Claude 討論 30 分鐘得到一個結論 → 對話關掉 → 結論消失。

這個 Claude Code skill 解這件事。

> 本工具是 [出口影像](https://tzukaoltd.com) 內部 AI 產線的知識捕捉元件，整理成獨立 skill 分享給同行朋友。

---

## 做什麼

使用者在對話結尾說 **「存起來」**，skill 自動：

1. 掃當前對話 → 提煉**主題**、**3-5 個 takeaway**、**可遷移規則**、**延伸問題**
2. 偵測使用者有哪些知識庫可用：Notion MCP / Obsidian / 本地 markdown
3. 問使用者選哪個
4. 依目的地格式化 + 寫入
5. 回報成功 + 路徑 / 連結

---

## 範例對話

```
你：下一季影像事業的漏斗怎麼設計
Claude：[跟你討論 20 分鐘]
你：好我大概想通了
你：存起來

Claude：我從這段對話提煉到：
  主題：下一季影像事業的漏斗設計
  核心 takeaway：
  1. 免費 skill 當流量入口 > 付費廣告
  2. Skool 階梯定價 $20/$30/$50 自動篩受眾
  3. DWY 是中段、DFY 是尾端，不要混賣
  可遷移規則：
  - 碰到新市場，先問「漏斗入口是什麼」
  延伸問題：
  - [ ] Skool vs Gumroad 哪個先做

  要改哪裡嗎？

你：不用改

Claude：存到哪？
  1. Notion（已連線）
  2. Obsidian（~/Documents/Obsidian/）
  3. 本地 markdown（~/Inbox/）
  4. 其他路徑

你：1

Claude：✓ 已存到 Notion「知識庫 / 下一季影像事業的漏斗設計」
  連結：https://notion.so/...
```

---

## 安裝

### 前提
- [Claude Code](https://claude.com/claude-code) 已裝
- 至少一個知識庫目的地（以下擇一或多）：
  - **Notion**：在 Claude Code 加 [Notion MCP](https://docs.claude.com/en/docs/claude-code/mcp)
  - **Obsidian**：vault 放在 `~/Documents/Obsidian/`（或其他常見路徑，自動偵測）
  - **本地**：不用任何設定，預設寫到 `~/Inbox/`

### 一鍵安裝

```bash
git clone https://github.com/keng1304/knowledge-capture.git ~/knowledge-capture
cd ~/knowledge-capture
./install.sh
```

`install.sh` 會：
1. 檢查 Claude Code 已裝
2. Symlink `skill/` 到 `~/.claude/skills/knowledge-capture/`
3. 預建 `~/Inbox/`

重開 Claude Code 就能用。

---

## 觸發關鍵字

| 說 | 會觸發 |
|---|---|
| 「存起來」 | ✓ |
| 「歸檔這個討論」 | ✓ |
| 「做成知識點」 | ✓ |
| 「寫進筆記」 | ✓ |
| 「這段很有用」 | ✓ |
| 「save this」 | ✓ |
| 「archive」 | ✓ |

---

## 輸出格式

所有目的地統一 schema：

```yaml
---
captured: "YYYY-MM-DD HH:mm"
source: claude-conversation
topic: "一句話主題"
tags: [tag1, tag2]
---

# 討論主題
# 核心 takeaway（3-5 條）
# 可遷移規則（1-3 條）
# 延伸問題（checkbox）
# 原對話片段（可選）
```

Notion 版用對應的 block 結構；Obsidian / 本地 markdown 直接套上面這份。

---

## 跟其他工具的關係

| 你想做 | 用這個 |
|---|---|
| 歸檔**跟 Claude 討論的結論** | `knowledge-capture`（就是這個）|
| 擷取 **YouTube / 文章** 做摘要 | 其他工具（等下個版本） |
| 建立**個人 wiki** | Obsidian / Notion，這 skill 幫你填資料 |

---

## 不做的事

- ❌ 不自動掃過去對話歷史（隱私 + 雜訊）
- ❌ 不幫你建 Notion connector（那是你自己要裝的）
- ❌ 不建自己的 SaaS / 雲端（全走你既有工具）

---

## 授權

MIT — 自由使用、修改、散佈、商用。

---

## 回饋

踩到 bug 或想加功能：開 GitHub issue 或 IG DM @keng_1304。
