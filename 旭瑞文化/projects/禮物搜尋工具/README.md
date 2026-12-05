# 禮物搜尋工具

期間：2026/6 ～ 2026/9
角色：從零建立專案並負責核心（133 筆非 merge commit），之後與另一位工程師協作

## 是什麼
營運人員日常工作的輔助工具（helper 服務）。營運在配置正式與測試環境的禮物資源時，用它加快速度，並減少出錯的機會。
- 直播平台的禮物與活動非常多，營運用這個工具搜尋、篩選禮物，勾選後匯出 Excel 並套用預設文案。

## 技術棧
- 語言：TypeScript、Python（標籤資料產生器）
- 框架：NestJS 11、Handlebars（SSR）、TypeORM
- 資料庫：MySQL、SQLite
- 外部服務：OpenAI API
- 套件：@nestjs/schedule（排程）、exceljs（匯出）
- 測試：Jest、testcontainers
- 基礎設施：GitLab CI（kaniko → ECR）

## 需求討論與規劃（PM 角色）
這個專案除了開發，我也負責需求端的溝通與功能規劃：
- 跟營運（需求端）討論找禮物的實際流程與痛點，整理成功能需求。
- 用 Figma 規劃畫面與流程。
- 用 AI 產出可互動的 prototype（HTML＋JS），讓需求端直接點操作確認流程，再進開發。
- 先寫設計規格與實作計畫再開發：專案最早的 commit 就是使用者模組的設計規格與實作計畫（2026-06-29）。
- 延伸聊聊：補上怎麼排優先順序、怎麼跟需求端確認範圍、有沒有砍掉或延後的需求例子。

## 做了什麼
- **禮物同步管線**：每小時用 cron 從後台增量拉資料，以 sync log 當 watermark。
  - 寫入包在單一交易裡，用 upsert；失敗就整批回滾、cursor 不前進，並防止重疊執行。
  - 把升級鏈、隨機鏈、幸運袋等四種父子關係統一成一張 membership 表，只對受影響的禮物依優先序重算父節點。
- **LLM 語意搜尋**：把關鍵字交給 LLM，從標籤池挑出語意相關的標籤再展開搜尋；LLM 失敗時降級成子字串搜尋。命中任一成員就回傳整個禮物家族。
- **標籤資料**：用 Python 從活動資料產生標籤，從 21 個擴充到 288 個（5,731 列對應）。
- **資料庫遷移**：從 SQLite 遷到 MySQL＋TypeORM，repository 全改成 async；用 testcontainers 起拋棄式 MySQL 跑 e2e。
- **基礎建設**：使用者識別、session、CSRF 防護、request log、GitLab CI。

## 備註
- 同步寫入目前暫時停用；MySQL 遷移在分支上，還沒合併。
